import EuLawLean.Time.Reg1182_71
import EuLawLean.GDPR.Breach
import EuLawLean.Digital.NIS2
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 910/2014 (eIDAS) as amended by Regulation (EU) 2024/1183 (European Digital
# Identity framework): electronic identification, European Digital Identity Wallets, trust services

Source: OJ L 257, 28.8.2014, p. 73, ELI <http://data.europa.eu/eli/reg/2014/910/oj>, consolidated
version 02014R0910-20241018 retrieved from CELLAR on 11 December 2026.

## Legal status at 11 December 2026

* Amendments recorded by CELLAR: Directive (EU) 2022/2555 (NIS2, whose Art. 42 deleted Art. 19
  eIDAS with effect from 18 October 2024, the date of the consolidated version; Arts. 17 to 19
  are gaps in the consolidated text) and Regulation (EU)
  2024/1183 of 11 April 2024 (OJ L, 2024/1183, 30.4.2024), in force on 20 May 2024 (CELLAR; the
  date also appears in Art. 51(4)), with its corrigendum of 9 April 2025, both already in the
  consolidated text used. Regulation 2024/1183 has no deferred application date of its own: the
  deferred obligations are tied to the implementing acts (Arts. 5a(1), 5f(2)) or carry their own
  dates (Art. 51).
* Implementing acts for the wallets: Commission Implementing Regulations (EU) 2024/2977,
  2024/2979, 2024/2980, 2024/2981 (certification, Art. 5c(6)) and 2024/2982, all of 28 November
  2024 and in force on 24 December 2024 (CELLAR). Arts. 5a(23) and 5c(6) required them "by
  21 November 2024": they came one week late (`walletActs_late`).
* Implementing Regulations (EU) 2015/1501 (interoperability framework, Art. 12(8)) and
  2015/1502 (assurance levels, Art. 8(3)), both of 8 September 2015 and in force on
  29 September 2015 (CELLAR); hence Art. 6 applies from 29 September 2018 (Art. 52(2)(c)).
* Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 6(1): recognition is mandatory only if the scheme is listed under Art. 9, the means has
  a level equal to or higher than the level required by the public sector body, the means is
  substantial or high, and the body uses substantial or high; no later than 12 months after the
  Commission publishes the list. Art. 6(2): a listed means at level low "may" be recognised.
* Art. 8(1) and (2): three levels, low, substantial and high; high provides "a higher degree of
  confidence" than substantial. The order is modelled by `AssuranceLevel.rank`.
* Art. 5a(1): at least one wallet per Member State within 24 months of the entry into force of
  the implementing acts of Arts. 5a(23) and 5c(6), i.e. by 24 December 2026. Art. 5a(11), (5)(d):
  wallets are provided under a scheme of assurance level high. Art. 5a(13): issuance, use and
  revocation free of charge to all natural persons; Art. 5a(5)(g): qualified electronic
  signatures by default and free of charge for natural persons, which Member States may limit to
  non-professional purposes.
* Art. 5b: relying parties register in the Member State of establishment (5b(1)), declare the
  intended use and data (5b(2)(c)), and may not request other data (5b(3)); they may not refuse
  pseudonyms where identification is not required by law (5b(9)).
* Art. 5e and Art. 10: suspension on a breach affecting reliability; withdrawal if not remedied
  within three months of the suspension; withdrawal earlier where the severity justifies it
  (Art. 5e(1) second subparagraph).
* Art. 5f(1): public sector bodies requiring eID accept wallets. Art. 5f(2): private relying
  parties, except micro and small enterprises (Recommendation 2003/361, reused from NIS2), that
  must use strong user authentication by law or contract, accept wallets upon the user's
  voluntary request no later than 36 months from the entry into force of the implementing acts,
  i.e. 24 December 2027. Art. 5f(3): very large online platforms requiring user authentication.
* Art. 13(1): liability for intentional or negligent damage; the claimant proves fault of a
  non-qualified provider; fault of a qualified provider is presumed unless it proves otherwise.
  Art. 13(2): no liability for use exceeding limitations notified in advance and recognisable to
  third parties.
* Art. 16(2): the maximum of the administrative fines must be at least EUR 5 000 000 (natural
  person) or the higher of EUR 5 000 000 and 1 % of the worldwide annual turnover of the
  undertaking in the preceding financial year (legal person).
* Art. 19a(1)(b): non-qualified providers notify significant breaches no later than 24 hours of
  having become aware. Art. 24(2)(fb): qualified providers within 24 hours "of the incident".
  The brief's single 24-hour rule is thus refined: the qualified period runs from the incident,
  not from awareness (`qualified_deadline_le`). Art. 24(3): revocation of a qualified
  certificate published within 24 hours after receipt of the request.
* Art. 20(1): audit at least every 24 months, report to the supervisory body within three
  working days of receipt; Art. 20(1a): supervisory body informed at least one month before a
  planned audit. Art. 20(3) to (3b): withdrawal of qualified status. Art. 24(2)(a): one month
  before a change, three months before ceasing activities.
* Art. 21: notification with a conformity assessment report; grant of status within three months
  of the notification; NIS2 competent authorities report within two months of the request; the
  service may start only after the status is indicated in the trusted list (21(3)); Art. 23(1):
  same condition for the EU trust mark.
* Art. 24(1a): identity verification for qualified certificates by wallet, notified eID means of
  level high, qualified certificate, other method of high confidence confirmed by a conformity
  assessment body, or physical presence.
* Arts. 25, 35, 41, 43: no denial of legal effect or admissibility solely because of the
  electronic form or the lack of qualified status; qualified signature: equivalent legal effect of
  a handwritten signature; qualified seal: presumption of integrity and correctness of origin;
  qualified time stamp: accuracy of date and time and integrity; qualified registered delivery:
  integrity, sending by the identified sender, receipt by the identified addressee, accuracy of
  the date and time. Art. 3(12) and Art. 26: a qualified signature is an advanced signature
  (four conditions) created by a qualified creation device and based on a qualified certificate.
* Art. 51: legacy secure signature creation devices until 21 May 2027; legacy qualified
  certificates for natural persons and remote device management without qualified status until
  21 May 2026; report on Art. 24(1) to (1b) by 21 May 2026.
* Art. 52: entry into force on 17 September 2014, application from 1 July 2016; Arts. 7 to 12(1)
  from 29 September 2015; Art. 6 from 29 September 2018.

## Case law (operative parts read on CELLAR in this run)

* C-362/21, judgment of 20 October 2022, points 1 to 3: an electronically signed administrative
  act may be declared invalid for lack of a qualified signature, provided not solely because the
  signature is electronic; the absence of a qualified certificate suffices to exclude a qualified
  signature; the court checks all conditions of Art. 3(12), Art. 26 and Annex I.
* C-466/22, judgment of 29 February 2024: courts must recognise the evidential value of a
  qualified signature as equivalent to a handwritten one, to the extent national law provides
  for a handwritten signature.
* C-302/23, judgment of 17 October 2024: Arts. 2(1), (3) and 25(1) do not preclude national
  rules allowing electronic lodging of procedural documents only through the court's ICT system.

## Assumptions

* Periods in hours use `GDPR.Breach.hourPeriodEnd` (Reg 1182/71 Art. 3(1)); periods in months
  use `Reg1182_71.periodEndDate` with the holidays of the authority concerned; working days use
  `AccessToDocuments.addWorkingDays`.
* "No later than 36 months" (Art. 5f(2)) and "within 24 months" (Art. 5a(1)) are read as: the
  obligation must be met on the last day of the period at the latest; a duty is binding from
  that day.
* Art. 6 says nothing on recognition of a substantial or high means for a service the body
  operates at level low; it is outside Art. 6 (`Recognition.notRequired`).
* Art. 5a(13) protects natural persons only; wallets for legal persons may be charged.
* Art. 5f(1) and (3) carry no date of their own; they are modelled as applying once wallets are
  provided.
* "Until 21 May 2026" and "until 21 May 2027" in Art. 51 include that day.
* The grounds for denying legal effect are given as a list; a national form requirement
  (Art. 2(3), C-362/21, C-302/23) is a ground other than electronic form or lack of qualified
  status.
* Qualitative requirements (security by design, open source, risk management, trustworthy
  systems) are Boolean inputs or not modelled.
-/

namespace EuLaw.Digital.EIDAS

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.GDPR.Breach (hourPeriodEnd)

/-! ## Dates (Art. 52, Regulation 2024/1183, implementing acts) -/

/-- Art. 52(1): publication in OJ L 257 of 28 August 2014. -/
def published : Date := ⟨2014, 8, 28⟩

/-- Art. 52(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := ⟨2014, 9, 17⟩

/-- Art. 52(1): the twentieth day after 28 August 2014 is 17 September 2014. -/
theorem entryIntoForce_twentieth :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = entryIntoForce := by
  decide

/-- Art. 52(2): general date of application. -/
def generalApplication : Date := ⟨2016, 7, 1⟩

/-- Art. 52(2)(b): date of application of the implementing acts of Arts. 8(3) and 12(8)
    (Implementing Regulations 2015/1502 and 2015/1501, in force 29 September 2015). Arts. 7, 8(1),
    8(2), 9, 10, 11 and 12(1) apply from that date. -/
def eidRulesApply : Date := ⟨2015, 9, 29⟩

/-- Art. 52(2)(c): Art. 6 applies three years after `eidRulesApply`. -/
def art6Applies : Date := eidRulesApply.addMonths 36

/-- Art. 52(2)(c): Art. 6 applies from 29 September 2018. -/
theorem art6Applies_eq : art6Applies = ⟨2018, 9, 29⟩ := by decide

/-- Art. 51(4): Regulation (EU) 2024/1183, in force on 20 May 2024. -/
def amendmentInForce : Date := ⟨2024, 5, 20⟩

/-- Arts. 5a(23), 5b(11), 5c(6): deadline for the wallet implementing acts. -/
def walletActsDue : Date := ⟨2024, 11, 21⟩

/-- Arts. 5a(23), 5c(6): Implementing Regulations 2024/2977 to 2024/2982, adopted 28 November
    2024. -/
def walletActsAdopted : Date := ⟨2024, 11, 28⟩

/-- Arts. 5a(1), 5f(2): entry into force of the implementing acts of Arts. 5a(23) and 5c(6). -/
def walletActsInForce : Date := ⟨2024, 12, 24⟩

/-- Art. 5a(23): the implementing acts were adopted after the deadline. -/
theorem walletActs_late : walletActsDue < walletActsAdopted := by decide

/-! ## Assurance levels (Art. 8) -/

/-- Art. 8(1): the assurance levels of an electronic identification means. -/
inductive AssuranceLevel where
  /-- Art. 8(2)(a): limited degree of confidence. -/
  | low
  /-- Art. 8(2)(b): substantial degree of confidence. -/
  | substantial
  /-- Art. 8(2)(c): higher degree of confidence than substantial. -/
  | high
  deriving DecidableEq, Repr

/-- Art. 8(2): the degree of confidence as a number (low < substantial < high). -/
def AssuranceLevel.rank : AssuranceLevel → Nat
  | .low => 0
  | .substantial => 1
  | .high => 2

/-- Art. 8(2): "equal to or higher" (Art. 6(1)(b)) compares the degrees of confidence. -/
instance : LE AssuranceLevel := ⟨fun a b => a.rank ≤ b.rank⟩

/-- Helper for Art. 8(2): the order is decidable. -/
instance (a b : AssuranceLevel) : Decidable (a ≤ b) := inferInstanceAs (Decidable (a.rank ≤ b.rank))

/-- Art. 8(2): distinct levels have distinct ranks. -/
theorem rank_injective (a b : AssuranceLevel) (h : a.rank = b.rank) : a = b := by
  cases a <;> cases b <;> simp_all [AssuranceLevel.rank]

/-- Art. 8(2): the order is reflexive. -/
theorem level_le_refl (a : AssuranceLevel) : a ≤ a := Nat.le_refl a.rank

/-- Art. 8(2): the order is transitive. -/
theorem level_le_trans {a b c : AssuranceLevel} (h1 : a ≤ b) (h2 : b ≤ c) : a ≤ c :=
  Nat.le_trans h1 h2

/-- Art. 8(2): the order is antisymmetric. -/
theorem level_le_antisymm {a b : AssuranceLevel} (h1 : a ≤ b) (h2 : b ≤ a) : a = b :=
  rank_injective a b (Nat.le_antisymm h1 h2)

/-- Art. 8(2): any two levels are comparable. -/
theorem level_le_total (a b : AssuranceLevel) : a ≤ b ∨ b ≤ a := Nat.le_total a.rank b.rank

/-- Art. 8(2): low is the lowest and high the highest level. -/
theorem low_le_high (a : AssuranceLevel) : AssuranceLevel.low ≤ a ∧ a ≤ AssuranceLevel.high := by
  cases a <;> decide

/-- Art. 8(2)(c): high is strictly above substantial, which is strictly above low. -/
theorem levels_strict :
    ¬ (AssuranceLevel.high ≤ .substantial) ∧ ¬ (AssuranceLevel.substantial ≤ .low) := by decide

/-! ## Mutual recognition (Art. 6, Art. 52(2)(c) and (3)) -/

/-- Art. 6(1): an electronic identification means issued in another Member State. -/
structure EIdMeans where
  /-- Art. 6(1)(a): issued under a scheme in the list published under Art. 9. -/
  listed : Bool
  /-- Art. 8(1): the assurance level of the means. -/
  level : AssuranceLevel
  deriving DecidableEq, Repr

/-- Art. 6(1): the outcome for a cross-border authentication. -/
inductive Recognition where
  /-- Art. 6(1): recognition is mandatory. -/
  | mandatory
  /-- Art. 6(2): a listed means at level low may be recognised. -/
  | optional
  /-- Outside Art. 6. -/
  | notRequired
  deriving DecidableEq, Repr

/-- Art. 6(1)(a) to (c): mandatory recognition for an online public service for which the
    public sector body requires level `required`. -/
def mustRecognise (m : EIdMeans) (required : AssuranceLevel) : Bool :=
  m.listed && decide (required ≤ m.level) && decide (AssuranceLevel.substantial ≤ m.level)
    && decide (AssuranceLevel.substantial ≤ required)

/-- Art. 6(1) and (2): mandatory, optional or not required. -/
def recognition (m : EIdMeans) (required : AssuranceLevel) : Recognition :=
  if mustRecognise m required then .mandatory
  else if m.listed && m.level == .low then .optional
  else .notRequired

/-- Art. 6(1)(b): a means of a higher level is recognised wherever one of a lower level is. -/
theorem mustRecognise_mono_level (l : Bool) (a b r : AssuranceLevel)
    (h : mustRecognise ⟨l, a⟩ r = true) (hab : a ≤ b) : mustRecognise ⟨l, b⟩ r = true := by
  revert h hab; cases l <;> cases a <;> cases b <;> cases r <;> decide

/-- Art. 6(1)(b) and (c): a means recognised for a service requiring level `r` is also recognised
    for a service requiring a lower level `r'`, as long as `r'` is substantial or high. -/
theorem mustRecognise_anti_required (m : EIdMeans) (r r' : AssuranceLevel)
    (h : mustRecognise m r = true) (h1 : r' ≤ r) (h2 : AssuranceLevel.substantial ≤ r') :
    mustRecognise m r' = true := by
  obtain ⟨l, a⟩ := m
  revert h h1 h2; cases l <;> cases a <;> cases r <;> cases r' <;> decide

/-- Art. 6(1)(c): counterexample: a listed means of level high is not mandatorily recognised for
    a service the public sector body operates at level low. -/
theorem no_duty_for_low_service : mustRecognise ⟨true, .high⟩ .low = false := by decide

/-- Art. 6(1)(b): a means of level low is never mandatorily recognised. -/
theorem low_never_mandatory (l : Bool) (r : AssuranceLevel) : mustRecognise ⟨l, .low⟩ r = false := by
  cases l <;> cases r <;> decide

/-- Art. 6(1)(b): the proviso "substantial or high" on the means follows from points (b) and
    (c) taken together. -/
theorem proviso_redundant (m : EIdMeans) (r : AssuranceLevel) :
    mustRecognise m r =
      (m.listed && decide (r ≤ m.level) && decide (AssuranceLevel.substantial ≤ r)) := by
  obtain ⟨l, a⟩ := m
  cases l <;> cases a <;> cases r <;> decide

/-- Art. 6(1)(a): an unlisted means is outside Art. 6. -/
theorem unlisted_notRequired (a r : AssuranceLevel) : recognition ⟨false, a⟩ r = .notRequired := by
  cases a <;> cases r <;> decide

/-- Art. 6(1) last subparagraph and Art. 52(3): recognition no later than 12 months after the
    publication of the list, but not before the date Art. 6 applies. -/
def recognitionDeadline (hol : List Date) (listPublished : Date) : Date :=
  let d := periodEndDate hol listPublished (.months 12)
  if art6Applies.toDays ≤ d.toDays then d else art6Applies

/-- Art. 52(3): the recognition deadline is never before 29 September 2018. -/
theorem art6Applies_le_recognitionDeadline (hol : List Date) (p : Date) :
    art6Applies ≤ recognitionDeadline hol p := by
  show art6Applies.toDays ≤ (recognitionDeadline hol p).toDays
  simp only [recognitionDeadline]
  split <;> omega

/-! ## European Digital Identity Wallets (Arts. 5a to 5f) -/

/-- Art. 5a(11) and (5)(d): wallets are provided under a scheme of assurance level high. -/
def walletLevel : AssuranceLevel := .high

/-- Art. 5a(11): a wallet meets any assurance level a relying party can require. -/
theorem wallet_meets_any (r : AssuranceLevel) : r ≤ walletLevel := (low_le_high r).2

/-- Art. 5a(1): last day for each Member State to provide at least one wallet, 24 months from the
    entry into force of the implementing acts (`hol`: holidays of the Member State). -/
def walletDeadline (hol : List Date) : Date := periodEndDate hol walletActsInForce (.months 24)

/-- Art. 5a(1): a Member State that has provided its first wallet on `firstWallet` (if any) is in
    breach on day `asOf` when the deadline has passed and no wallet has been provided. -/
def walletProvisionBreach (hol : List Date) (firstWallet : Option Date) (asOf : Date) : Bool :=
  decide ((walletDeadline hol).toDays < asOf.toDays) &&
    (match firstWallet with
     | some w => decide (asOf.toDays < w.toDays)
     | none => true)

/-- Art. 5a(1): no breach is possible on or before the deadline. -/
theorem no_breach_before_deadline (hol : List Date) (w : Option Date) (d : Date)
    (h : d.toDays ≤ (walletDeadline hol).toDays) : walletProvisionBreach hol w d = false := by
  simp only [walletProvisionBreach]
  have : decide ((walletDeadline hol).toDays < d.toDays) = false := by
    simp only [decide_eq_false_iff_not]; omega
  rw [this]; rfl

/-- Art. 5a(13) and (5)(g): a wallet operation. -/
inductive WalletOperation where
  /-- Art. 5a(13): issuance. -/
  | issuance
  /-- Art. 5a(13): use. -/
  | use
  /-- Art. 5a(13): revocation. -/
  | revocation
  /-- Art. 5a(5)(g): signing by means of a qualified electronic signature. -/
  | qualifiedSignature (professionalPurpose : Bool)
  deriving DecidableEq, Repr

/-- Art. 5a(13) and (5)(g): whether the operation must be free of charge. `msLimits`: the Member
    State limits free qualified signatures to non-professional purposes (Art. 5a(5) second
    subparagraph). -/
def mustBeFree (naturalPerson msLimits : Bool) : WalletOperation → Bool
  | .qualifiedSignature prof => naturalPerson && !(msLimits && prof)
  | _ => naturalPerson

/-- Art. 5a(13): issuance, use and revocation are free for every natural person. -/
theorem free_for_natural_persons (msLimits : Bool) :
    mustBeFree true msLimits .issuance = true ∧ mustBeFree true msLimits .use = true ∧
      mustBeFree true msLimits .revocation = true := by
  cases msLimits <;> decide

/-- Art. 5a(5)(g) and second subparagraph: a natural person signing for non-professional purposes
    always signs free of charge, whatever the Member State's choice. -/
theorem qes_free_nonprofessional (msLimits : Bool) :
    mustBeFree true msLimits (.qualifiedSignature false) = true := by
  cases msLimits <;> rfl

/-- Art. 5a(5) second subparagraph: counterexample: where the Member State limits free
    signatures, professional use may be charged. -/
theorem qes_professional_may_be_charged :
    mustBeFree true true (.qualifiedSignature true) = false := by decide

/-- Art. 5b: a wallet-relying party. -/
structure RelyingParty where
  /-- Art. 5b(1): registered in the Member State where it is established. -/
  registered : Bool
  /-- Art. 5b(2)(c): the data indicated at registration. -/
  registeredData : List String
  deriving DecidableEq, Repr

/-- Art. 5b(1) and (3): a request for `requested` data is lawful only for a registered relying
    party and only for data indicated at registration. -/
def requestLawful (rp : RelyingParty) (requested : List String) : Bool :=
  rp.registered && requested.all (fun x => rp.registeredData.contains x)

/-- Art. 5b(3): requesting less data than a lawful request remains lawful. -/
theorem requestLawful_subset (rp : RelyingParty) (req req' : List String)
    (h : requestLawful rp req = true) (hs : ∀ x ∈ req', x ∈ req) :
    requestLawful rp req' = true := by
  simp only [requestLawful, Bool.and_eq_true, List.all_eq_true] at *
  exact ⟨h.1, fun x hx => h.2 x (hs x hx)⟩

/-- Art. 5b(1): an unregistered relying party may request nothing. -/
theorem unregistered_no_request (d : List String) (req : List String) :
    requestLawful ⟨false, d⟩ req = false := rfl

/-- Art. 5b(9): a relying party may refuse a pseudonym only where Union or national law
    requires the identification of the user. -/
def mayRefusePseudonym (identificationRequiredByLaw : Bool) : Bool := identificationRequiredByLaw

/-- Art. 5f(2): a private relying party. -/
structure PrivateRelyingParty where
  /-- Art. 5f(2): headcount and financial figures (Recommendation 2003/361, Annex, Art. 2). -/
  size : EuLaw.Digital.NIS2.Size
  /-- Art. 5f(2): strong user authentication required by Union or national law or by contract. -/
  strongAuthRequired : Bool
  deriving Repr

/-- Art. 5f(2): last day by which private relying parties must accept wallets, 36 months from the
    entry into force of the implementing acts. -/
def privateRelianceDeadline (hol : List Date) : Date :=
  periodEndDate hol walletActsInForce (.months 36)

/-- Art. 5f(2): on day `d`, the relying party must accept the wallet a user voluntarily offers. -/
def mustAcceptWallet (hol : List Date) (p : PrivateRelyingParty) (userRequests : Bool) (d : Date) :
    Bool :=
  p.strongAuthRequired && p.size.mediumOrLarger && userRequests &&
    decide ((privateRelianceDeadline hol).toDays ≤ d.toDays)

/-- Art. 5f(2): micro and small enterprises are exempt. -/
theorem small_exempt (hol : List Date) (p : PrivateRelyingParty) (u : Bool) (d : Date)
    (h : p.size.mediumOrLarger = false) : mustAcceptWallet hol p u d = false := by
  simp [mustAcceptWallet, h]

/-- Art. 5f(2): only upon the voluntary request of the user. -/
theorem only_on_request (hol : List Date) (p : PrivateRelyingParty) (d : Date) :
    mustAcceptWallet hol p false d = false := by
  simp [mustAcceptWallet]

/-- Art. 5f(2): once binding, the duty stays binding. -/
theorem mustAcceptWallet_mono (hol : List Date) (p : PrivateRelyingParty) (u : Bool) {d d' : Date}
    (h : mustAcceptWallet hol p u d = true) (hd : d ≤ d') : mustAcceptWallet hol p u d' = true := by
  have hd' : d.toDays ≤ d'.toDays := hd
  simp only [mustAcceptWallet, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨h.1, by omega⟩

/-- Art. 5f(3): a very large online platform requiring user authentication accepts the wallet
    upon the user's voluntary request, for the minimum data necessary. -/
def vlopMustAcceptWallet (requiresUserAuth userRequests : Bool) : Bool :=
  requiresUserAuth && userRequests

/-- Art. 5f(1): a public sector body requiring electronic identification for an online service
    accepts wallets. -/
def publicBodyMustAcceptWallet (requiresEId : Bool) : Bool := requiresEId

/-! ## Security breaches of wallets and notified schemes (Art. 5e, Art. 10) -/

/-- Art. 5e and Art. 10: status of the wallets or of the cross-border authentication. -/
inductive BreachStatus where
  /-- Art. 5e(3), Art. 10(2): provision re-established (or never suspended). -/
  | active
  /-- Art. 5e(1), Art. 10(1): suspended. -/
  | suspended
  /-- Art. 5e(1) second subparagraph and (2), Art. 10(3): withdrawn. -/
  | withdrawn
  deriving DecidableEq, Repr

/-- Art. 5e(2) and Art. 10(3): last day to remedy, three months from the suspension. -/
def remedyDeadline (hol : List Date) (suspendedOn : Date) : Date :=
  periodEndDate hol suspendedOn (.months 3)

/-- Art. 5e(1) to (3) and Art. 10: status on day `today` after a suspension on `suspendedOn`;
    `remediedOn` is the day of the remedy (if any), `severe` the severity justifying immediate
    withdrawal (Art. 5e(1) second subparagraph). -/
def breachStatus (hol : List Date) (suspendedOn : Date) (remediedOn : Option Date) (severe : Bool)
    (today : Date) : BreachStatus :=
  if severe then .withdrawn
  else
    let dl := (remedyDeadline hol suspendedOn).toDays
    match remediedOn with
    | some r =>
      if r.toDays ≤ dl ∧ r.toDays ≤ today.toDays then .active
      else if dl < today.toDays then .withdrawn else .suspended
    | none => if dl < today.toDays then .withdrawn else .suspended

/-- Art. 5e(2): an unremedied breach leads to withdrawal after the three months. -/
theorem withdrawn_after_three_months (hol : List Date) (s t : Date)
    (h : (remedyDeadline hol s).toDays < t.toDays) : breachStatus hol s none false t = .withdrawn := by
  simp [breachStatus, h]

/-- Art. 5e(1): without severity, never withdrawn within the three months. -/
theorem not_withdrawn_within (hol : List Date) (s t : Date) (r : Option Date)
    (h : t.toDays ≤ (remedyDeadline hol s).toDays) : breachStatus hol s r false t ≠ .withdrawn := by
  simp only [breachStatus]
  cases r with
  | none => simp only [Bool.false_eq_true, ↓reduceIte]; split <;> first | omega | decide
  | some r =>
    simp only [Bool.false_eq_true, ↓reduceIte]
    split
    · decide
    · split <;> first | omega | decide

/-! ## Trust services: breach notification and revocation (Arts. 19a, 24, NIS2) -/

/-- Arts. 19a(1)(b) and 24(2)(fb): a security breach or disruption at a trust service provider.
    Times are minutes. -/
structure SecurityBreach where
  /-- Art. 24(2)(fb): minute of the incident. -/
  incidentAt : Nat
  /-- Art. 19a(1)(b): minute the provider became aware. -/
  awareAt : Nat
  /-- Arts. 19a(1)(b), 24(2)(fb): significant impact on the trust service or on personal data. -/
  significantImpact : Bool
  deriving DecidableEq, Repr

/-- Art. 19a(1)(b) (non-qualified, 24 hours from awareness) and Art. 24(2)(fb) (qualified,
    24 hours from the incident): first minute after the notification period, if any. -/
def notificationDeadline (qualified : Bool) (b : SecurityBreach) : Option Nat :=
  if b.significantImpact then
    some (hourPeriodEnd 24 (if qualified then b.incidentAt else b.awareAt))
  else none

/-- Arts. 19a(1)(b), 24(2)(fb): no duty without significant impact. -/
theorem no_notification_without_impact (q : Bool) (b : SecurityBreach)
    (h : b.significantImpact = false) : notificationDeadline q b = none := by
  simp [notificationDeadline, h]

/-- Art. 24(2)(fb): the qualified provider's deadline, running from the incident, is never later
    than the non-qualified one, running from awareness. -/
theorem qualified_deadline_le (b : SecurityBreach) (h : b.incidentAt ≤ b.awareAt)
    (hs : b.significantImpact = true) :
    ∃ q n, notificationDeadline true b = some q ∧ notificationDeadline false b = some n ∧ q ≤ n := by
  refine ⟨hourPeriodEnd 24 b.incidentAt, hourPeriodEnd 24 b.awareAt,
    by simp [notificationDeadline, hs], by simp [notificationDeadline, hs], ?_⟩
  unfold hourPeriodEnd
  omega

/-- Art. 19a(1)(b) with Art. 23(4) NIS2: the non-qualified provider's deadline coincides with the
    NIS2 incident notification deadline for a trust service incident. -/
theorem nonQualified_eq_nis2 (b : SecurityBreach) (hs : b.significantImpact = true) :
    notificationDeadline false b =
      some (EuLaw.Digital.NIS2.notificationDeadline ⟨b.awareAt, true⟩) := by
  simp [notificationDeadline, hs, EuLaw.Digital.NIS2.notificationDeadline]

/-- Art. 24(2)(fb): the deadline lies more than 24 and at most 25 hours after the incident
    (Reg 1182/71 Art. 3(1): the hour of the incident does not count). -/
theorem qualified_deadline_bounds (t : Nat) :
    t + 24 * 60 < hourPeriodEnd 24 t ∧ hourPeriodEnd 24 t ≤ t + 25 * 60 := by
  unfold hourPeriodEnd; omega

/-- Art. 24(3): first minute after the 24 hours to publish the revocation of a qualified
    certificate, from receipt of the request at minute `requestAt`. -/
def revocationDeadline (requestAt : Nat) : Nat := hourPeriodEnd 24 requestAt

/-! ## Qualified trust service providers: supervision and initiation (Arts. 20, 21, 23, 24) -/

/-- Art. 20(1): last day for the next audit, 24 months after the last one. -/
def nextAuditDue (hol : List Date) (lastAudit : Date) : Date :=
  periodEndDate hol lastAudit (.months 24)

/-- Art. 20(1): an audit on `next` respects the 24-month rhythm. -/
def auditInTime (hol : List Date) (lastAudit next : Date) : Bool :=
  decide (next.toDays ≤ (nextAuditDue hol lastAudit).toDays)

/-- Art. 20(1): day number of the last day to submit the conformity assessment report, three
    working days after receipt. -/
def reportDeadline (hol : List Date) (receivedOn : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol receivedOn.toDays 3

/-- Art. 20(1a) (one month before a planned audit) and Art. 24(2)(a) (one month before a change,
    three months before ceasing): advance notice of `months` months given on `notice` for an
    event on `event`. -/
def noticeInTime (months : Nat) (notice event : Date) : Bool :=
  decide ((notice.addMonths months).toDays ≤ event.toDays)

/-- Art. 21(2): last day for the supervisory body to grant qualified status, three months after
    the notification. -/
def statusDecisionDeadline (hol : List Date) (notifiedOn : Date) : Date :=
  periodEndDate hol notifiedOn (.months 3)

/-- Art. 21(2) second subparagraph: last day for the NIS2 competent authority to report on
    Art. 21 NIS2, two months after the request. -/
def nis2VerificationDeadline (hol : List Date) (requestedOn : Date) : Date :=
  periodEndDate hol requestedOn (.months 2)

/-- Art. 21(1) and (2): status is granted when the notification came with a conformity
    assessment report and the verification is positive. -/
def grantsStatus (withReport verifiedCompliant : Bool) : Bool := withReport && verifiedCompliant

/-- Art. 21(3): a qualified service may start once its status is indicated in the trusted list
    (Art. 22(1)) on `listedOn`. -/
def mayStartQualified (listedOn : Option Date) (d : Date) : Bool :=
  match listedOn with
  | some l => decide (l.toDays ≤ d.toDays)
  | none => false

/-- Art. 23(1): the EU trust mark may be used after the status is indicated in the trusted list. -/
def mayUseTrustMark (listedOn : Option Date) (d : Date) : Bool := mayStartQualified listedOn d

/-- Art. 21(3): never before listing. -/
theorem no_start_unlisted (d : Date) : mayStartQualified none d = false := rfl

/-- Arts. 21(3) and 23(1): the trust mark and the start of the service go together. -/
theorem trustMark_iff_start (l : Option Date) (d : Date) :
    mayUseTrustMark l d = mayStartQualified l d := rfl

/-- Art. 21(3): once allowed, always allowed (until withdrawal, not modelled here). -/
theorem mayStart_mono (l : Option Date) {d d' : Date} (h : mayStartQualified l d = true)
    (hd : d ≤ d') : mayStartQualified l d' = true := by
  have hd' : d.toDays ≤ d'.toDays := hd
  cases l with
  | none => simp [mayStartQualified] at h
  | some l => simp only [mayStartQualified, decide_eq_true_eq] at *; omega

/-- Art. 20(3) to (3b): facts on which the supervisory body decides to withdraw qualified
    status. -/
structure SupervisionFacts where
  /-- Art. 20(3): failure to fulfil a requirement of the Regulation. -/
  failure : Bool
  /-- Art. 20(3): remedy provided within the time limit set. -/
  remedied : Bool
  /-- Art. 20(3a): the NIS2 competent authority reports a failure under Art. 21 NIS2. -/
  nis2Failure : Bool
  /-- Art. 20(3b): the GDPR supervisory authority reports a failure under the GDPR. -/
  gdprFailure : Bool
  /-- Art. 20(3) to (3b): justified by the extent, duration and consequences of the failure. -/
  justified : Bool
  deriving DecidableEq, Repr

/-- Art. 20(3) to (3b): the supervisory body shall withdraw the qualified status. -/
def mustWithdrawStatus (f : SupervisionFacts) : Bool :=
  f.justified && ((f.failure && !f.remedied) || f.nis2Failure || f.gdprFailure)

/-- Art. 20(3): a timely remedy prevents withdrawal on that ground alone. -/
theorem remedy_prevents (f : SupervisionFacts) (h1 : f.remedied = true) (h2 : f.nis2Failure = false)
    (h3 : f.gdprFailure = false) : mustWithdrawStatus f = false := by
  simp [mustWithdrawStatus, h1, h2, h3]

/-- Art. 24(1a): methods for verifying identity before issuing a qualified certificate. -/
inductive IdVerification where
  /-- Art. 24(1a)(a): European Digital Identity Wallet. -/
  | wallet
  /-- Art. 24(1a)(a): notified electronic identification means of the given level. -/
  | notifiedEId (level : AssuranceLevel)
  /-- Art. 24(1a)(b): qualified certificate itself issued after (a), (c) or (d). -/
  | qualifiedCertificate (issuedAfterACD : Bool)
  /-- Art. 24(1a)(c): other method of high confidence, confirmed by a conformity assessment
      body. -/
  | otherMethod (confirmedByCAB : Bool)
  /-- Art. 24(1a)(d): physical presence. -/
  | physicalPresence
  deriving DecidableEq, Repr

/-- Art. 24(1a): the method is admissible. -/
def IdVerification.admissible : IdVerification → Bool
  | .wallet => true
  | .notifiedEId l => l == .high
  | .qualifiedCertificate b => b
  | .otherMethod c => c
  | .physicalPresence => true

/-- Art. 24(1a)(a): a notified means is admissible exactly at level high; substantial is not
    enough. -/
theorem notifiedEId_admissible_iff (l : AssuranceLevel) :
    (IdVerification.notifiedEId l).admissible = true ↔ l = .high := by
  cases l <;> decide

/-! ## Liability and burden of proof (Art. 13) -/

/-- Art. 13(1): state of the evidence on intention or negligence. -/
inductive FaultEvidence where
  /-- The claimant proved intention or negligence. -/
  | faultProven
  /-- The provider proved the damage occurred without its intention or negligence. -/
  | noFaultProven
  /-- Neither is proved. -/
  | unclear
  deriving DecidableEq, Repr

/-- Art. 13: a damages claim against a trust service provider. -/
structure DamageClaim where
  /-- Art. 13(1): the provider is a qualified trust service provider. -/
  qualified : Bool
  /-- Art. 13(1): damage caused by a failure to comply with the Regulation. -/
  damageFromInfringement : Bool
  /-- Art. 13(1) second and third subparagraphs: the evidence on fault. -/
  evidence : FaultEvidence
  /-- Art. 13(2): damage from use exceeding limitations notified in advance and recognisable to
      third parties. -/
  beyondNotifiedLimits : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1) and (2): the provider is liable. -/
def liable (c : DamageClaim) : Bool :=
  c.damageFromInfringement && !c.beyondNotifiedLimits &&
    (if c.qualified then decide (c.evidence ≠ .noFaultProven)
     else decide (c.evidence = .faultProven))

/-- Art. 13(1): the presumption favours the claimant: whenever a non-qualified provider is
    liable, a qualified one would be liable on the same facts. -/
theorem nonQualified_liable_imp_qualified (c : DamageClaim) (h : liable { c with qualified := false } = true) :
    liable { c with qualified := true } = true := by
  obtain ⟨q, d, e, b⟩ := c
  revert h; cases q <;> cases d <;> cases e <;> cases b <;> decide

/-- Art. 13(1) third subparagraph: counterexample: with unclear evidence the qualified provider is
    liable and the non-qualified one is not. -/
theorem presumption_matters :
    liable ⟨true, true, .unclear, false⟩ = true ∧ liable ⟨false, true, .unclear, false⟩ = false := by
  decide

/-- Art. 13(2): no liability for use beyond the notified limitations. -/
theorem limits_shield (c : DamageClaim) (h : c.beyondNotifiedLimits = true) : liable c = false := by
  simp [liable, h]

/-! ## Penalties (Art. 16) -/

/-- Art. 16(2): the minimum the national maximum fine must reach, in cents, for a provider
    (`legalPerson`) with worldwide annual turnover `turnover` (cents) of the undertaking in the
    preceding financial year. -/
def minimumMaxFine (legalPerson : Bool) (turnover : Nat) : Nat :=
  if legalPerson then max 500000000 (turnover / 100) else 500000000

/-- Art. 16(2): a national maximum complies. -/
def nationalMaxCompliant (legalPerson : Bool) (turnover nationalMax : Nat) : Bool :=
  decide (minimumMaxFine legalPerson turnover ≤ nationalMax)

/-- Art. 16(2): never below EUR 5 million. -/
theorem five_million_le (lp : Bool) (t : Nat) : 500000000 ≤ minimumMaxFine lp t := by
  unfold minimumMaxFine; split <;> omega

/-- Art. 16(2)(b): monotone in turnover. -/
theorem minimumMaxFine_mono (lp : Bool) {t t' : Nat} (h : t ≤ t') :
    minimumMaxFine lp t ≤ minimumMaxFine lp t' := by
  unfold minimumMaxFine
  have : t / 100 ≤ t' / 100 := Nat.div_le_div_right h
  split <;> omega

/-! ## Legal effects (Arts. 3(12), 25, 26, 35, 41, 43) -/

/-- Arts. 25, 35, 41, 43: the instruments whose legal effects are regulated. -/
inductive Instrument where
  /-- Art. 25: electronic signature. -/
  | signature
  /-- Art. 35: electronic seal. -/
  | seal
  /-- Art. 41: electronic time stamp. -/
  | timeStamp
  /-- Art. 43: data sent and received using an electronic registered delivery service. -/
  | registeredDelivery
  deriving DecidableEq, Repr

/-- Arts. 25(2), 35(2), 41(2), 43(2): effects attached to qualified instruments. -/
inductive Effect where
  /-- Art. 25(2): equivalent legal effect of a handwritten signature. -/
  | handwrittenEquivalent
  /-- Arts. 35(2), 41(2), 43(2): presumption of integrity of the data. -/
  | integrity
  /-- Art. 35(2): presumption of correctness of the origin of the data. -/
  | origin
  /-- Arts. 41(2), 43(2): presumption of accuracy of the date and time. -/
  | dateTime
  /-- Art. 43(2): presumption of sending by the identified sender. -/
  | sending
  /-- Art. 43(2): presumption of receipt by the identified addressee. -/
  | receipt
  deriving DecidableEq, Repr

/-- Arts. 25(2), 35(2), 41(2), 43(2): effects of an instrument, qualified or not. -/
def effects : Instrument → Bool → List Effect
  | .signature, true => [.handwrittenEquivalent]
  | .seal, true => [.integrity, .origin]
  | .timeStamp, true => [.dateTime, .integrity]
  | .registeredDelivery, true => [.integrity, .sending, .receipt, .dateTime]
  | _, false => []

/-- Arts. 25(2), 35(2), 41(2), 43(2): only qualified instruments carry these effects. -/
theorem nonQualified_no_effects (i : Instrument) : effects i false = [] := by cases i <;> rfl

/-- Arts. 25(2), 35(2), 41(2), 43(2): every qualified instrument carries at least one effect. -/
theorem qualified_has_effect (i : Instrument) : effects i true ≠ [] := by cases i <;> decide

/-- Art. 35(2): counterexample: a qualified seal enjoys presumptions, not the equivalence with a
    handwritten signature, which Art. 25(2) reserves to qualified signatures. -/
theorem seal_not_handwritten : Effect.handwrittenEquivalent ∉ effects .seal true := by decide

/-- Arts. 25(1), 35(1), 41(1), 43(1): grounds given for denying legal effect or admissibility. -/
inductive Ground where
  /-- The instrument is in electronic form. -/
  | electronicForm
  /-- The instrument does not meet the requirements of the qualified instrument. -/
  | notQualified
  /-- Art. 2(3): a form requirement of Union or national law (C-362/21, C-302/23). -/
  | formRequirement
  /-- Any other ground (e.g. evidence of forgery). -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 25(1), 35(1), 41(1), 43(1): denial is permitted only if it does not rest solely on the
    electronic form or the lack of qualified status. -/
def denialPermitted (grounds : List Ground) : Bool :=
  grounds.any (fun g => g == .formRequirement || g == .other)

/-- Arts. 25(1), 35(1), 41(1), 43(1): electronic form and lack of qualified status alone never
    justify a denial. -/
theorem nondiscrimination (gs : List Ground) (h : ∀ g ∈ gs, g = .electronicForm ∨ g = .notQualified) :
    denialPermitted gs = false := by
  unfold denialPermitted
  rw [List.any_eq_false]
  intro g hg
  rcases h g hg with rfl | rfl <;> decide

/-- Art. 26 and Art. 3(12): an electronic signature as presented in proceedings. -/
structure Signature where
  /-- Art. 26(a): uniquely linked to the signatory. -/
  uniquelyLinked : Bool
  /-- Art. 26(b): capable of identifying the signatory. -/
  identifies : Bool
  /-- Art. 26(c): created with data under the signatory's sole control. -/
  soleControl : Bool
  /-- Art. 26(d): subsequent change in the data detectable. -/
  changeDetectable : Bool
  /-- Art. 3(12): created by a qualified signature creation device (Annex II). -/
  qscd : Bool
  /-- Arts. 3(12), 3(15): based on a qualified certificate (issued by a qualified provider,
      Annex I). -/
  qualifiedCertificate : Bool
  deriving DecidableEq, Repr

/-- Art. 26: advanced electronic signature. -/
def Signature.advanced (s : Signature) : Bool :=
  s.uniquelyLinked && s.identifies && s.soleControl && s.changeDetectable

/-- Art. 3(12): qualified electronic signature. -/
def Signature.qualified (s : Signature) : Bool := s.advanced && s.qscd && s.qualifiedCertificate

/-- Art. 3(12) as read in C-362/21, point 2: without a qualified certificate a signature is not
    qualified. -/
theorem no_certificate_not_qualified (s : Signature) (h : s.qualifiedCertificate = false) :
    s.qualified = false := by
  simp [Signature.qualified, h]

/-- Art. 3(12): a qualified signature is advanced. -/
theorem qualified_advanced (s : Signature) (h : s.qualified = true) : s.advanced = true := by
  simp only [Signature.qualified, Bool.and_eq_true] at h
  exact h.1.1

/-- Art. 25(2) as read in C-466/22: a court must give a qualified signature the evidential value
    of a handwritten signature where national law provides for a handwritten signature. -/
def handwrittenValueRequired (s : Signature) (nationalHandwrittenRule : Bool) : Bool :=
  s.qualified && nationalHandwrittenRule

/-! ## Transitional measures (Art. 51) -/

/-- Art. 51(1): secure signature creation devices under Directive 1999/93 remain qualified
    creation devices until 21 May 2027. -/
def legacyDeviceQualified (d : Date) : Bool := decide (d.toDays ≤ (⟨2027, 5, 21⟩ : Date).toDays)

/-- Art. 51(2): qualified certificates issued to natural persons under Directive 1999/93 remain
    qualified certificates until 21 May 2026. Art. 51(3): remote device management without
    qualified status until the same day. -/
def legacyCertificateQualified (d : Date) : Bool :=
  decide (d.toDays ≤ (⟨2026, 5, 21⟩ : Date).toDays)

/-- Art. 51(4): last day for providers qualified before 20 May 2024 to report on Art. 24(1) to
    (1b). -/
def legacyReportDue : Date := ⟨2026, 5, 21⟩

/-- Art. 51(1) and (2): the device transition outlasts the certificate transition. -/
theorem legacy_device_outlasts (d : Date) (h : legacyCertificateQualified d = true) :
    legacyDeviceQualified d = true := by
  simp only [legacyCertificateQualified, legacyDeviceQualified, decide_eq_true_eq] at *
  have : (⟨2026, 5, 21⟩ : Date).toDays ≤ (⟨2027, 5, 21⟩ : Date).toDays := by decide
  omega

/-! ### Art. 50 of 32014R0910: repeal -/

/-- Art. 50 of 32014R0910: Directive 1999/93/EC is repealed with effect from 1 July 2016; references to the repealed act are read as references to this act. -/
def art50Repealed : String := "Directive 1999/93/EC"

/-- Art. 50 of 32014R0910: the repeal takes effect on 1 July 2016. -/
def art50RepealEffective : EuLaw.Time.Date := ⟨2016, 7, 1⟩

end EuLaw.Digital.EIDAS

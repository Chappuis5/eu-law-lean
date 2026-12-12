import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2023/2854 (Data Act)

Source: OJ L, 2023/2854, 22.12.2023, <http://data.europa.eu/eli/reg/2023/2854/oj>, text retrieved
from CELLAR (`celex/32023R2854`) on 10 December 2026. CELLAR lists no amending act and no
consolidated version other than the original (02023R2854-20231222). Acts adopted under it
include Commission Recommendation (EU) 2026/2394 of 29 October 2026 (non-binding model
contractual terms on data access and use and standard contractual clauses for cloud computing
contracts, Art. 41) and the Commission guidance on vehicle data
(2025). Enforcement and penalties are national (Arts. 37 and 40); the Data Act sets no fine
amounts (for personal data, GDPR fines apply, Art. 40(4)).

## Pending: Digital Omnibus, not modelled

The Digital Omnibus proposal COM(2025) 837 (19 November 2025, procedure 2025/0360(COD)) would
amend the Data Act. On 10 December 2026 it was not adopted: the Council adopted its negotiating
mandate on 21 October 2026; in Parliament a draft report of the ITRE and LIBE co-rapporteurs
(22 June 2026) drew over 1 750 amendments and no committee vote was recorded (Legislative
Observatory and Legislative Train, update of 20 November 2026). Main changes proposed, as
reported in commentary: integration of the Data Governance Act (data intermediation, data
altruism, re-use of protected public sector data) and the free flow of non-personal data into the
Data Act; for contracts concluded on or before 12 September 2025, exemptions from the switching
obligations for adapted (custom-made) services and for SME and small mid-cap providers of
non-infrastructure services, with Art. 29 (switching charges) still applying; express
proportionate early termination penalties in fixed-term contracts; Chapter V limited to public
emergencies (the "exceptional need" for other tasks removed); a lower threshold for refusing
access on trade-secret grounds ("likely" instead of "highly likely" serious economic damage),
plus a ground based on third-country risk. None of this changes the dates modelled here; the
abolition of switching charges on 12 January 2027 is kept.

## What is modelled

* Art. 50: application from 12 September 2025; Art. 3(1) (design for access) applies to connected
  products and related services placed on the market after 12 September 2026; Chapter IV
  (Art. 13) applies to contracts concluded after 12 September 2025, and from 12 September 2027
  to contracts concluded on or before that date that are of indefinite duration or due to expire
  at least 10 years from 11 January 2024.
* Art. 4: access by the user, free of charge; restrictions for security (4(2)), trade secrets
  withheld without agreed or respected measures (4(7)), refusal in exceptional circumstances on
  serious economic damage (4(8)); each limitation is notified to the competent authority.
* Art. 9: compensation in business-to-business relations; for an SME or a not-for-profit research
  organisation recipient without non-SME partner or linked enterprises, it shall not exceed the
  costs of making the data available (Art. 9(2)(a)). (Correction to the brief: Art. 9(4) refers
  to SMEs and not-for-profit research organisations, not to micro, small and medium enterprises
  separately.)
* Art. 13: unfair terms unilaterally imposed on an enterprise: blacklist (13(4)), grey list
  (13(5), presumed unfair, rebuttable), general clause (13(3)); exclusions (13(2), 13(8)).
* Arts. 14 to 22: exceptional need; decline or modification within 5 working days (public
  emergency) or 30 working days (other exceptional need) of receipt (Art. 18(2)); compensation
  (Art. 20).
* Arts. 23 to 31: switching. Maximum notice period two months (25(2)(d)); maximum transitional
  period 30 calendar days (25(2)(a)); if technically unfeasible, notice to the customer within 14
  working days of the switching request and an alternative period not exceeding seven months
  (25(4)); the customer may extend once (25(5), no limit is set); data retrieval at least 30
  calendar days after the transitional period (25(2)(g)). Art. 29: reduced switching charges
  (not exceeding direct costs) from 11 January 2024 to 12 January 2027, no charges from
  12 January 2027. Art. 31: custom-built services are exempt from Arts. 23(d), 29, 30(1) and (3);
  non-production test versions from the whole Chapter.

## Assumptions

* Day and month periods follow Regulation 1182/71 Art. 3 (`EuLaw.Time.Reg1182_71.periodEnd`,
  holidays as a parameter), and working-day periods count working days only, starting the day
  after receipt (Art. 3(1) and 3(3)).
* Art. 29: on 12 January 2027 itself, paragraph 1 applies (no charges).
* Art. 31(1) and (2) are inputs (`ServiceKind`).
* Art. 13: whether a term is within the scope of 13(1) (data access and use, or liability and
  remedies for data-related obligations), unilaterally imposed (13(6)), reflects Union law
  (13(2)), or defines the main subject matter or price (13(8)), and whether a grey-list
  presumption is rebutted or a term grossly deviates from good commercial practice (13(3)), are
  inputs. The exceptions inside points 13(5)(f) ("serious grounds") and (g) (valid reason and
  termination right) are treated as rebutting the presumption.
* "Without undue delay", "reasonable" compensation and the existence of an exceptional need are
  not computed.
-/

namespace EuLaw.Digital.DataAct

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 29 and 50) -/

def applicationDate : Date := ⟨2025, 9, 12⟩
/-- Art. 50, third paragraph: products placed on the market after this date. -/
def designObligationAfter : Date := ⟨2026, 9, 12⟩
/-- Art. 50, sixth paragraph. -/
def legacyContractsFrom : Date := ⟨2027, 9, 12⟩
/-- Art. 50(b): 10 years from 11 January 2024. -/
def legacyExpiryThreshold : Date := ⟨2034, 1, 11⟩
/-- Art. 29(2). -/
def reducedChargesFrom : Date := ⟨2024, 1, 11⟩
/-- Art. 29(1). -/
def chargesAbolishedFrom : Date := ⟨2027, 1, 12⟩

/-- Art. 50: Art. 3(1) applies to a connected product placed on the market on `placed`. -/
def art3_1Applies (placed : Date) : Bool := decide (designObligationAfter < placed)

/-- A business-to-business contract on data. -/
structure B2BContract where
  concluded : Date
  /-- `none`: indefinite duration. -/
  expiry : Option Date
  deriving DecidableEq, Repr

/-- Art. 50: Chapter IV (Art. 13) applies to the contract on day `d`. -/
def chapterIVApplies (c : B2BContract) (d : Date) : Bool :=
  decide (applicationDate ≤ d) &&
    (decide (applicationDate < c.concluded) ||
      (decide (legacyContractsFrom ≤ d) &&
        match c.expiry with
        | none => true
        | some e => decide (legacyExpiryThreshold ≤ e)))

/-! ## Access by the user (Arts. 3 and 4) -/

/-- Facts of an access request by a user. -/
structure AccessRequest where
  /-- Art. 3(1): the user can access the data directly from the product or service. -/
  directlyAccessible : Bool := false
  /-- Art. 4(2): a contractual restriction because access could undermine security requirements,
      with serious adverse effect on health, safety or security of natural persons. -/
  securityRestriction : Bool := false
  /-- Art. 4(6): the data include trade secrets. -/
  tradeSecret : Bool := false
  /-- Art. 4(6), 4(7): confidentiality measures agreed. -/
  measuresAgreed : Bool := true
  /-- Art. 4(7): the user implements them and does not undermine confidentiality. -/
  measuresRespected : Bool := true
  /-- Art. 4(8): exceptional circumstances, serious economic damage highly likely, duly
      substantiated. -/
  seriousDamageDemonstrated : Bool := false
  deriving DecidableEq, Repr

inductive AccessOutcome where
  /-- Art. 3(1): the user accesses the data directly. -/
  | direct
  /-- Art. 4(1): the data holder makes the data available. -/
  | granted
  /-- Art. 4(2): access restricted or prohibited by contract. -/
  | restricted
  /-- Art. 4(7): trade-secret data withheld or suspended. -/
  | withheld
  /-- Art. 4(8): refused on a case-by-case basis. -/
  | refused
  deriving DecidableEq, Repr

/-- Art. 4: outcome of a request. -/
def access (r : AccessRequest) : AccessOutcome :=
  if r.directlyAccessible then .direct
  else if r.securityRestriction then .restricted
  else if r.tradeSecret && r.seriousDamageDemonstrated then .refused
  else if r.tradeSecret && !(r.measuresAgreed && r.measuresRespected) then .withheld
  else .granted

/-- Arts. 4(2), 4(7), 4(8): the data holder notifies the competent authority (Art. 37). -/
def notifyAuthority : AccessOutcome → Bool
  | .restricted | .withheld | .refused => true
  | _ => false

/-- Arts. 3(1) and 4(1): what the user pays for access. -/
def userCharge (_ : AccessRequest) : Nat := 0

/-! ## Compensation (Art. 9) -/

/-- A data recipient in a business-to-business relation. -/
structure Recipient where
  /-- An SME or a not-for-profit research organisation. -/
  smeOrResearch : Bool
  /-- It has partner or linked enterprises that are not SMEs. -/
  nonSmePartnerOrLinked : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(4): the cap on compensation (`none`: only "reasonable", may include a margin). -/
def compensationCap (r : Recipient) (costsOfMakingAvailable : Nat) : Option Nat :=
  if r.smeOrResearch && !r.nonSmePartnerOrLinked then some costsOfMakingAvailable else none

def compensationWithinCap (r : Recipient) (costs amount : Nat) : Bool :=
  match compensationCap r costs with
  | none => true
  | some c => decide (amount ≤ c)

/-! ## Unfair contractual terms (Art. 13) -/

inductive TermKind where
  /-- 13(4)(a). -/
  | excludeLiabilityIntentGrossNegligence
  /-- 13(4)(b). -/
  | excludeRemedies
  /-- 13(4)(c). -/
  | exclusiveRightToInterpret
  /-- 13(5)(a). -/
  | limitRemedies
  /-- 13(5)(b). -/
  | detrimentalDataUse
  /-- 13(5)(c). -/
  | preventDataUse
  /-- 13(5)(d). -/
  | preventTermination
  /-- 13(5)(e). -/
  | preventCopy
  /-- 13(5)(f). -/
  | unreasonablyShortNotice
  /-- 13(5)(g). -/
  | unilateralSubstantialChange
  /-- Any other term (13(3)). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 13(4): always unfair. -/
def TermKind.blacklisted : TermKind → Bool
  | .excludeLiabilityIntentGrossNegligence | .excludeRemedies | .exclusiveRightToInterpret => true
  | _ => false

/-- Art. 13(5): presumed unfair. -/
def TermKind.greyListed : TermKind → Bool
  | .limitRemedies | .detrimentalDataUse | .preventDataUse | .preventTermination | .preventCopy
  | .unreasonablyShortNotice | .unilateralSubstantialChange => true
  | _ => false

structure Term where
  kind : TermKind
  /-- 13(1): concerns data access and use, or liability and remedies for data obligations. -/
  inScope : Bool := true
  /-- 13(6): unilaterally imposed by an enterprise on another enterprise. -/
  unilaterallyImposed : Bool := true
  /-- 13(2): reflects mandatory or default Union law. -/
  reflectsUnionLaw : Bool := false
  /-- 13(8): defines the main subject matter or concerns the adequacy of the price. -/
  mainSubjectOrPrice : Bool := false
  /-- 13(5): presumption rebutted (or an exception within points (f) and (g)). -/
  presumptionRebutted : Bool := false
  /-- 13(3): grossly deviates from good commercial practice, contrary to good faith. -/
  grossDeviation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 13: whether the term is unfair. -/
def unfair (t : Term) : Bool :=
  t.inScope && t.unilaterallyImposed && !t.reflectsUnionLaw && !t.mainSubjectOrPrice &&
    (t.kind.blacklisted || (t.kind.greyListed && !t.presumptionRebutted) || t.grossDeviation)

/-- Art. 13(1): an unfair term is not binding on the enterprise on which it was imposed;
    the rest of the contract stays binding if severable (13(7)). -/
def binding (t : Term) : Bool := !unfair t

/-! ## Exceptional need (Arts. 14 to 22) -/

inductive Need where
  /-- Art. 15(1)(a). -/
  | publicEmergency
  /-- Art. 15(1)(b): a specific task in the public interest, non-personal data only. -/
  | otherTask
  deriving DecidableEq, Repr

structure B2GRequest where
  need : Need
  received : Date
  personalData : Bool := false
  /-- Art. 14: the data holder is a legal person other than a public sector body. -/
  holderLegalPersonNotPublic : Bool := true
  /-- Arts. 15(2), 20(1) and (3). -/
  holderMicroOrSmall : Bool := false
  /-- Art. 20(4): official statistics where national law does not allow purchase. -/
  officialStatisticsNoPurchase : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 14 and 15: the data holder must make the data available (if the need is shown). -/
def mustComply (r : B2GRequest) : Bool :=
  r.holderLegalPersonNotPublic &&
    match r.need with
    | .publicEmergency => true
    | .otherTask => !r.personalData && !r.holderMicroOrSmall

/-- Art. 18(2): working days for declining or seeking modification. -/
def Need.declineWorkingDays : Need → Nat
  | .publicEmergency => 5
  | .otherTask => 30

/-- Day number of the `n`-th working day after day `x` (Regulation 1182/71 Art. 3(1), (3)). -/
def workingDaysAfter (hol : List Date) (x : Nat) : Nat → Nat
  | 0 => x
  | n + 1 => nextWorkingDay hol (workingDaysAfter hol x n + 1)

/-- Art. 18(2): last day to decline or seek modification of the request. -/
def declineDeadline (hol : List Date) (r : B2GRequest) : Nat :=
  workingDaysAfter hol r.received.toDays r.need.declineWorkingDays

inductive Compensation where
  /-- Art. 20(1): free of charge. -/
  | free
  /-- Arts. 20(2), (3): fair compensation: technical and organisational costs and a reasonable
      margin. -/
  | fair
  deriving DecidableEq, Repr

/-- Art. 20. -/
def compensation (r : B2GRequest) : Compensation :=
  match r.need with
  | .publicEmergency => if r.holderMicroOrSmall then .fair else .free
  | .otherTask => if r.officialStatisticsNoPurchase then .free else .fair

/-! ## Switching between data processing services (Arts. 23 to 31) -/

/-- Art. 25(2)(d). -/
def maxNoticeMonths : Nat := 2
/-- Art. 25(2)(a). -/
def maxTransitionDays : Nat := 30
/-- Art. 25(4). -/
def maxAlternativeMonths : Nat := 7
/-- Art. 25(4). -/
def unfeasibilityNoticeWorkingDays : Nat := 14
/-- Art. 25(2)(g). -/
def minRetrievalDays : Nat := 30

/-- The switching terms of a contract (Art. 25). -/
structure SwitchingTerms where
  noticeMonths : Nat
  transitionDays : Nat
  retrievalDays : Nat
  /-- Art. 25(5): the customer may extend the transitional period once. -/
  customerExtensionOnce : Bool
  deriving DecidableEq, Repr

/-- Art. 25(2) and (5): the contractual figures are within the limits. -/
def termsCompliant (t : SwitchingTerms) : Bool :=
  decide (t.noticeMonths ≤ maxNoticeMonths) && decide (t.transitionDays ≤ maxTransitionDays) &&
    decide (minRetrievalDays ≤ t.retrievalDays) && t.customerExtensionOnce

/-- A switching process. -/
structure Switch where
  /-- The day the customer makes the switching request. -/
  request : Date
  /-- The contractual notice period (at most two months). -/
  noticeMonths : Nat
  /-- Art. 25(4): the day the provider notified technical unfeasibility, if it did. -/
  unfeasibilityNotified : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 25(2)(a): the transitional period is initiated after the notice period. -/
def transitionStart (s : Switch) : Date := s.request.addMonths s.noticeMonths

/-- Art. 25(4): last day for notifying technical unfeasibility. -/
def unfeasibilityDeadline (hol : List Date) (s : Switch) : Nat :=
  workingDaysAfter hol s.request.toDays unfeasibilityNoticeWorkingDays

/-- Art. 25(4): a valid unfeasibility notice. -/
def alternativeAvailable (hol : List Date) (s : Switch) : Bool :=
  match s.unfeasibilityNotified with
  | some d => decide (d.toDays ≤ unfeasibilityDeadline hol s)
  | none => false

/-- Arts. 25(2)(a) and 25(4): last day of the transitional period, unless the customer extends
    it (Art. 25(5)). -/
def latestTransitionEnd (hol : List Date) (s : Switch) : Nat :=
  if alternativeAvailable hol s then periodEnd hol (transitionStart s) (.months maxAlternativeMonths)
  else periodEnd hol (transitionStart s) (.days maxTransitionDays)

/-- Art. 31: kinds of data processing service. -/
inductive ServiceKind where
  | standard
  /-- Art. 31(1): custom-built, not offered at broad commercial scale. -/
  | customBuilt
  /-- Art. 31(2): non-production version for testing and evaluation, for a limited period. -/
  | nonProductionTest
  deriving DecidableEq, Repr

/-- Art. 29: the maximum switching charge on day `d`, given the provider's costs directly linked
    to the switching process; `none` if Art. 29 sets no limit. -/
def maxSwitchingCharge (k : ServiceKind) (d : Date) (directCosts : Nat) : Option Nat :=
  match k with
  | .standard =>
      if chargesAbolishedFrom ≤ d then some 0
      else if reducedChargesFrom ≤ d then some directCosts
      else none
  | .customBuilt | .nonProductionTest => none

/-! ## Theorems -/

/-- Art. 29(1): from 12 January 2027 no switching charge may be imposed. -/
theorem charges_zero_from_2027 (d : Date) (h : chargesAbolishedFrom ≤ d) (c : Nat) :
    maxSwitchingCharge .standard d c = some 0 := by
  simp [maxSwitchingCharge, h]

/-- Art. 29(3): a reduced charge never exceeds the direct costs. -/
theorem charge_le_costs (d : Date) (c x : Nat) (h : maxSwitchingCharge .standard d c = some x) :
    x ≤ c := by
  by_cases h1 : chargesAbolishedFrom ≤ d <;> by_cases h2 : reducedChargesFrom ≤ d <;>
    simp [maxSwitchingCharge, h1, h2] at h <;> omega

/-- Art. 29: the limit never increases over time. -/
theorem charge_antitone (a b : Date) (hab : a ≤ b) (c x y : Nat)
    (ha : maxSwitchingCharge .standard a c = some x)
    (hb : maxSwitchingCharge .standard b c = some y) : y ≤ x := by
  have hab' : a.toDays ≤ b.toDays := hab
  by_cases h1 : chargesAbolishedFrom ≤ b
  · simp [maxSwitchingCharge, h1] at hb; omega
  · have h1' : ¬ chargesAbolishedFrom ≤ a := fun h => h1 (Nat.le_trans h hab')
    by_cases h2 : reducedChargesFrom ≤ a <;> by_cases h3 : reducedChargesFrom ≤ b <;>
      simp [maxSwitchingCharge, h1, h1', h2, h3] at ha hb <;> omega

/-- Art. 25(2)(a): without a valid unfeasibility notice the transitional period ends at the
    latest 30 days after it starts (extended only by Regulation 1182/71 Art. 3(4)). -/
theorem transition_30 (hol : List Date) (s : Switch) (h : alternativeAvailable hol s = false) :
    latestTransitionEnd hol s = periodEnd hol (transitionStart s) (.days 30) := by
  simp [latestTransitionEnd, h, maxTransitionDays]

/-- Art. 25(4): at most seven months after the start, whatever the notice. -/
theorem transition_le_seven_months (hol : List Date) (s : Switch)
    (h : periodEnd hol (transitionStart s) (.days 30) ≤
      periodEnd hol (transitionStart s) (.months 7)) :
    latestTransitionEnd hol s ≤ periodEnd hol (transitionStart s) (.months 7) := by
  unfold latestTransitionEnd maxAlternativeMonths maxTransitionDays
  split
  · exact Nat.le_refl _
  · exact h

/-- Art. 25(2)(a): the transitional period lasts at least 30 days. -/
theorem transition_ge_30 (hol : List Date) (s : Switch) (h : alternativeAvailable hol s = false) :
    (transitionStart s).toDays + 30 ≤ latestTransitionEnd hol s := by
  rw [transition_30 hol s h]; exact days_le_periodEnd hol _ 30

/-- An unfeasibility notice after the 14 working days does not open the alternative period. -/
theorem late_notice (hol : List Date) (s : Switch) (d : Date)
    (hd : s.unfeasibilityNotified = some d) (hlate : unfeasibilityDeadline hol s < d.toDays) :
    alternativeAvailable hol s = false := by
  simp [alternativeAvailable, hd]; omega

theorem workingDaysAfter_step (hol : List Date) (x n : Nat) :
    workingDaysAfter hol x n < workingDaysAfter hol x (n + 1) :=
  Nat.lt_of_lt_of_le (Nat.lt_succ_self _) (le_nextWorkingDay hol _)

/-- `n` working days take at least `n` calendar days. -/
theorem le_workingDaysAfter (hol : List Date) (x n : Nat) : x + n ≤ workingDaysAfter hol x n := by
  induction n with
  | zero => exact Nat.le_refl _
  | succ n ih => have := workingDaysAfter_step hol x n; omega

theorem workingDaysAfter_mono (hol : List Date) (x : Nat) {n m : Nat} (h : n ≤ m) :
    workingDaysAfter hol x n ≤ workingDaysAfter hol x m := by
  induction m with
  | zero => cases h; exact Nat.le_refl _
  | succ m ih =>
    rcases Nat.lt_or_eq_of_le h with h' | h'
    · have := ih (Nat.le_of_lt_succ h'); have := workingDaysAfter_step hol x m; omega
    · rw [h']; exact Nat.le_refl _

/-- Art. 18(2): the period for declining a public emergency request is never longer than for
    other requests received on the same day. -/
theorem emergency_decline_shorter (hol : List Date) (r : B2GRequest) :
    workingDaysAfter hol r.received.toDays Need.publicEmergency.declineWorkingDays ≤
      workingDaysAfter hol r.received.toDays Need.otherTask.declineWorkingDays :=
  workingDaysAfter_mono hol _ (by decide)

/-- Art. 15(2): micro and small enterprises never have to provide data outside public
    emergencies. -/
theorem microSmall_only_emergency (r : B2GRequest) (h : r.holderMicroOrSmall = true)
    (hc : mustComply r = true) : r.need = .publicEmergency := by
  cases hn : r.need <;> simp_all [mustComply]

/-- Art. 20(1): only micro and small enterprises are compensated in a public emergency. -/
theorem emergency_free (r : B2GRequest) (hn : r.need = .publicEmergency)
    (h : r.holderMicroOrSmall = false) : compensation r = .free := by
  simp [compensation, hn, h]

/-- Art. 13(4): a blacklisted term within scope, unilaterally imposed, not reflecting Union law
    and not on the main subject matter or price, is never binding. -/
theorem blacklisted_not_binding (t : Term) (hb : t.kind.blacklisted = true) (hs : t.inScope = true)
    (hu : t.unilaterallyImposed = true) (hl : t.reflectsUnionLaw = false)
    (hm : t.mainSubjectOrPrice = false) : binding t = false := by
  simp [binding, unfair, hb, hs, hu, hl, hm]

/-- Art. 13(2): a term reflecting Union law is never unfair. -/
theorem unionLaw_binding (t : Term) (h : t.reflectsUnionLaw = true) : binding t = true := by
  simp [binding, unfair, h]

/-- Art. 13(1), 13(6): a negotiated term is outside Art. 13. -/
theorem negotiated_binding (t : Term) (h : t.unilaterallyImposed = false) : binding t = true := by
  simp [binding, unfair, h]

/-- The blacklist and the grey list do not overlap. -/
theorem lists_disjoint (k : TermKind) : !(k.blacklisted && k.greyListed) = true := by
  cases k <;> rfl

/-- Art. 9(4): an SME recipient never pays more than the costs of making the data available. -/
theorem sme_cap (r : Recipient) (hs : r.smeOrResearch = true) (hp : r.nonSmePartnerOrLinked = false)
    (costs amount : Nat) (h : compensationWithinCap r costs amount = true) : amount ≤ costs := by
  simp [compensationWithinCap, compensationCap, hs, hp] at h; exact h

/-- Art. 4: every limitation of access is notified to the competent authority. -/
theorem limitation_notified (r : AccessRequest) :
    notifyAuthority (access r) = true ↔
      (access r ≠ .direct ∧ access r ≠ .granted) := by
  cases h : access r <;> simp [notifyAuthority]

/-- Art. 50: Art. 3(1) does not apply to products placed on the market on 12 September 2026. -/
theorem art3_boundary : art3_1Applies ⟨2026, 9, 12⟩ = false ∧ art3_1Applies ⟨2026, 9, 13⟩ = true := by
  decide

/-! ### Art. 46 of 32023R2854: committee procedure -/

/-- Art. 46(1) of 32023R2854: the Commission is assisted by the Committee established by Regulation (EU) 2022/868, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art46Committee : String := "the Committee established by Regulation (EU) 2022/868"

/-- Art. 46(2) of 32023R2854: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art46ExaminationProcedure : Bool := true

/-- Art. 46(2) of 32023R2854: no provision that a missing opinion bars adoption. -/
def art46NoOpinionBars : Bool := false

end EuLaw.Digital.DataAct

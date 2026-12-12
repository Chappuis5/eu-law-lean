import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Economy.Euro

/-!
# Investor-Compensation Schemes Directive 97/9/EC (partial)

Directive 97/9/EC of the European Parliament and of the Council of 3 March 1997 on
investor-compensation schemes, OJ L 84, 26.3.1997, p. 22,
ELI http://data.europa.eu/eli/dir/1997/9/oj.

## Version used

Original text 31997L0009 (CELLAR). CELLAR records no amending act and no corrigendum, so the
original text is the text in force on 11 December 2026. The Directive still cross-refers to
Directives 93/22/EEC (repealed by Directive 2004/39/EC, as the title of that Directive quoted in
C-671/13 shows), 77/780/EEC, 89/646/EEC, 94/19/EC, 91/308/EEC and 78/660/EEC (whose status was
not checked in this run); the model keeps the notions they define ("investment firm", "instruments", "investment
business", money laundering) as inputs and does not map them to the successor acts.
Art. 2(3) refers to Directive 94/19/EC; the module `EuLaw.Banking.DepositGuarantee` models
Directive 2014/49/EU and is not presented as that Directive: the scheme covers in Art. 2(3) are
inputs, and the tests use its coverage level only as an illustrative deposit-guarantee cover.
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1(4): an investor is a person who has entrusted money or instruments to an investment
  firm in connection with investment business; Art. 1(5): all places of business of a firm in
  the same host Member State form a single branch.
* Art. 2(1): no investment firm may carry on investment business unless it belongs to a scheme,
  except a credit institution exempt from a deposit-guarantee scheme under Art. 3(1) of
  Directive 94/19/EC with equivalent protection (Member State option) and the Art. 5(3)
  alternative arrangements.
* Art. 2(2): cover is triggered by a determination of the competent authorities or a judicial
  ruling, whichever is the earlier; it covers the inability to repay money or to return
  instruments. The Directive sets no time limit for the determination (in particular no 21-day
  limit).
* Art. 2(3): a claim on a credit institution under both this Directive and Directive 94/19/EC
  is directed to one scheme; no claim is compensated more than once.
* Art. 2(4): the claim is assessed at the date of the determination or ruling, with set-off and
  counterclaims, instruments at market value where possible.
* Art. 3: claims from transactions with a money-laundering conviction are excluded.
* Art. 4(1): cover of not less than ECU 20 000 per investor; until 31 December 1999 a lower
  level of at least ECU 15 000 could be retained (spent). Art. 4(2) and Annex I: optional
  exclusion or lower cover for eight categories of investors. Art. 4(3): greater cover allowed.
  Art. 4(4): optional limit to a percentage of the claim, at least 90 % of the claim as long as
  the amount paid is less than ECU 20 000.
* Art. 5(2): exclusion of a member after not less than 12 months' notice, with the express
  consent of the competent authorities; cover continues for business transacted during the
  notice period. Art. 5(3), (4): alternative arrangements, otherwise withdrawal of the
  authorisation. Art. 6: after withdrawal, cover continues for business transacted up to the
  withdrawal.
* Art. 7(1): the home scheme covers investors at branches in other Member States; until
  31 December 1999 its cover could not exceed the host scheme (spent); voluntary supplementary
  cover from the host scheme where the host cover is higher or wider. Annex II(d): the host
  scheme's liability is limited to the excess of its cover over the home cover. Art. 7(2):
  exclusion of a branch after not less than 12 months' notice; business transacted before the
  exclusion stays covered.
* Art. 8(1): cover applies to the aggregate claim on the same firm, whatever the number of
  accounts, the currency and the location; optional exclusion or lower cover of funds in
  non-Member State currencies (not instruments). Art. 8(2): each investor's share in joint
  business, equal shares absent special provisions; optional aggregation of a partnership
  without legal personality as one investor. Art. 8(3): the person absolutely entitled receives
  the compensation if identified before the determination or ruling; not for
  collective-investment undertakings.
* Art. 9(1): a period for submitting claims, if fixed, of not less than five months from the
  determination or ruling or from its publication; its expiry cannot be invoked against an
  investor unable to assert his right in time. Art. 9(2): payment at the latest within three
  months of the establishment of eligibility and amount; no extension may exceed three months,
  and only in wholly exceptional circumstances and special cases. Art. 9(3): payment may be suspended while an investor is
  charged with a money-laundering offence, pending judgment.
* Art. 10(1) to (3), Art. 11: information to investors (Boolean inputs).
* Art. 12: subrogation of the scheme for amounts equal to its payments.
* Art. 14: Commission report by 31 December 1999. Art. 15(1): transposition by 26 September
  1998. Art. 16: Art. 12 of Directive 93/22/EEC repealed from that date. Art. 17: entry into
  force on the day of publication, 26 March 1997.

## Case law (operative parts read on CELLAR in this run)

* C-671/13 Indėlių ir investicijų draudimas and Nemaniūnas, 25 June 2015, points 2 and 3: an exclusion of
  claims from the deposit-guarantee scheme does not exclude them from investor compensation
  other than under Art. 4(2); Arts. 2(2) and 4(2) preclude making compensation conditional on
  the firm having used the funds or securities without the investor's consent
  (`compensation_ignores_consent_and_dgs`).
* Joined Cases C-688/15 and C-109/16 Anisimovienė and Others, 22 March 2018, point 2: where a claim falls
  under both schemes and the legislature has not directed it, the holder chooses the scheme
  (`dualClaimScheme`).

## Units and assumptions

Amounts are in euro cents, rates in basis points. ECU amounts are converted one to one
(`EuLaw.Economy.Euro.ecuToEuro`, Regulation 1103/97 Art. 2(1)).

Assumptions:
* Art. 4(4): a Member State percentage below 90 % is read as applying only once the resulting
  payment reaches EUR 20 000; below that the payment is at least 90 % of the claim
  (`art44Floor`, rounded up to the cent). A flat percentage below 90 % breaches Art. 4(4)
  (`flat_eighty_breaches`).
* Art. 4(2) and Annex I: an investor in several categories gets the lowest treatment; a lower
  level of cover is a cap on the payment.
* Art. 8(1): the lower cover for non-Member State currencies is a cap on the part of the
  aggregate claim in those currencies.
* Art. 3: the conviction removes the claims of the transactions concerned from the aggregate
  claim, not the investor's other claims.
* Art. 2(4): set-off is deducted from the aggregate claim before the cover limits.
* Art. 8(2): the equal split is rounded down to the cent; a share fixed by special provisions is
  an input in basis points.
* Art. 8(3): if the person absolutely entitled was not identified before the determination or
  ruling, the investor remains the payee (the text is silent).
* Art. 9: periods are computed under Regulation 1182/71 (Art. 3(2)(c), (4)); the extension of
  Art. 9(2) runs from the end of the first three-month period, and the total extension is capped
  at three months (the text only says that no extension may exceed three months).
* Art. 5(2), 7(2): the exclusion may take effect on or after the day 12 months after the notice;
  business transacted on the day of exclusion of a member is still covered (Art. 5(2) "during
  that period"), that of a branch only before that day (Art. 7(2) "before the date").
-/

namespace EuLaw.Finance.InvestorCompensation

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- Helper for Art. 4: an amount in euro, in cents. -/
def eur (n : Nat) : Nat := n * 100

/-! ## Dates (Arts. 4(1), 7(1), 14 to 17) -/

/-- Art. 17: published in OJ L 84 of 26 March 1997; in force on the day of publication. -/
def entryIntoForce : Date := ⟨1997, 3, 26⟩

/-- Art. 15(1): transposition deadline, 26 September 1998. -/
def transpositionDeadline : Date := ⟨1998, 9, 26⟩

/-- Art. 16: Art. 12 of Directive 93/22/EEC is repealed from the Art. 15(1) date. -/
def repealOfArt12Dir93_22 : Date := transpositionDeadline

/-- Arts. 4(1), 7(1) second subparagraphs and 14: the transitional date 31 December 1999. -/
def transitionalEnd : Date := ⟨1999, 12, 31⟩

/-- Art. 14: the Commission report is due no later than 31 December 1999. -/
def commissionReportDeadline : Date := transitionalEnd

/-! ## Definitions and membership (Arts. 1 and 2(1)) -/

/-- Art. 1(1): the two kinds of investment firm: authorised under Directive 93/22/EEC, or a
    credit institution authorised for investment services. -/
inductive FirmKind where
  | investmentFirm
  | creditInstitution
  deriving DecidableEq, Repr

/-- Art. 1(5): all places of business of a firm in the same host Member State are one branch;
    the number of branches of a firm given the Member States (numbered) of its places. -/
def branchCount (placesMemberStates : List Nat) : Nat := placesMemberStates.eraseDups.length

/-- Art. 2(1) second subparagraph: the conditions for exempting a credit institution. -/
structure CIExemption where
  /-- The Member State uses the option. -/
  optionUsed : Bool
  /-- Exempt from a deposit-guarantee scheme under Art. 3(1) of Directive 94/19/EC. -/
  dgsExempt : Bool
  /-- Protection and information given to depositors also given to investors on the same terms. -/
  sameTerms : Bool
  /-- Protection at least equivalent to an investor-compensation scheme. -/
  equivalent : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1) second subparagraph: the exemption applies when all conditions are met. -/
def CIExemption.applies (e : CIExemption) : Bool :=
  e.optionUsed && e.dgsExempt && e.sameTerms && e.equivalent

/-- Art. 2(1): a firm may carry on investment business only as a member of a scheme, as an
    exempt credit institution, or under Art. 5(3) alternative arrangements. -/
def mayCarryOnBusiness (k : FirmKind) (member : Bool) (e : CIExemption) (art53 : Bool) : Bool :=
  member || (k == .creditInstitution && e.applies) || art53

/-- Art. 2(1): an investment firm (not a credit institution) outside any scheme and without
    alternative arrangements may not carry on investment business. -/
theorem investmentFirm_must_belong (e : CIExemption) :
    mayCarryOnBusiness .investmentFirm false e false = false := by
  simp [mayCarryOnBusiness]

/-! ## Trigger (Art. 2(2)) and dual claims (Art. 2(3)) -/

/-- Art. 2(2): cover is triggered by the determination or the ruling, whichever is earlier. -/
def triggerDate : Option Date → Option Date → Option Date
  | some a, some b => some (if a.toDays ≤ b.toDays then a else b)
  | some a, none => some a
  | none, b => b

/-- Art. 2(2): the trigger is never later than the determination. -/
theorem trigger_le_determination (a : Date) (r : Option Date) :
    ∃ t, triggerDate (some a) r = some t ∧ t.toDays ≤ a.toDays := by
  cases r with
  | none => exact ⟨a, rfl, Nat.le_refl _⟩
  | some b =>
    refine ⟨if a.toDays ≤ b.toDays then a else b, rfl, ?_⟩
    split <;> omega

/-- Art. 2(2): the trigger is never later than the ruling. -/
theorem trigger_le_ruling (d : Option Date) (b : Date) :
    ∃ t, triggerDate d (some b) = some t ∧ t.toDays ≤ b.toDays := by
  cases d with
  | none => exact ⟨b, rfl, Nat.le_refl _⟩
  | some a =>
    refine ⟨if a.toDays ≤ b.toDays then a else b, rfl, ?_⟩
    split <;> omega

/-- Art. 2(2): without a determination or ruling there is no cover. -/
theorem no_trigger : triggerDate none none = none := rfl

/-- Art. 2(3): the two schemes to which a dual claim on a credit institution may go. -/
inductive Scheme where
  | investorCompensation
  | depositGuarantee
  deriving DecidableEq, Repr

/-- Art. 2(3), as interpreted in C-688/15 (point 2): the Member State's direction prevails;
    absent a direction, the holder of the claim chooses. -/
def dualClaimScheme (direction : Option Scheme) (holderChoice : Scheme) : Scheme :=
  direction.getD holderChoice

/-- Art. 2(3) last sentence: a dual claim is compensated once, by the scheme it goes to. -/
def dualClaimPayout (icsCover dgsCover : Nat) : Scheme → Nat
  | .investorCompensation => icsCover
  | .depositGuarantee => dgsCover

/-- C-688/15, point 2: absent a direction, the court cannot choose; the holder's choice
    applies. -/
theorem holder_chooses (s : Scheme) : dualClaimScheme none s = s := rfl

/-- Art. 2(3): a direction by the Member State binds whatever the holder prefers. -/
theorem direction_binds (d s : Scheme) : dualClaimScheme (some d) s = d := rfl

/-- Art. 2(3): no claim is compensated more than once: the payment never exceeds the better of
    the two covers. -/
theorem dualClaim_once (i g : Nat) (s : Scheme) : dualClaimPayout i g s ≤ max i g := by
  cases s
  · exact Nat.le_max_left _ _
  · exact Nat.le_max_right _ _

/-! ## Claims (Arts. 1(4), 2(2), 2(4), 3, 8) -/

/-- Art. 2(2): money owed to or held for investors, or instruments belonging to them. -/
inductive AssetKind where
  | money
  | instrument
  deriving DecidableEq, Repr

/-- Arts. 2(2), 2(4), 3 and 8: one holding of an investor with the investment firm. -/
structure Holding where
  /-- Art. 2(2): money or instruments. -/
  kind : AssetKind
  /-- Art. 2(4): amount of money, or market value of the instruments, at the trigger date, in
      cents, that the firm is unable to repay or return. -/
  value : Nat
  /-- Arts. 1(4), 2(2): entrusted and held in connection with investment business. -/
  inConnection : Bool := true
  /-- Art. 8(1) second subparagraph: funds in a currency other than those of the Member States. -/
  nonMemberCurrency : Bool := false
  /-- Art. 3: a money-laundering conviction relates to the transactions concerned. -/
  mlConviction : Bool := false
  /-- Art. 8(2): number of persons with rights in joint investment business. -/
  holders : Nat := 1
  /-- Art. 8(2), (3): the investor's share under special provisions, in basis points. -/
  specialShareBp : Option Nat := none
  /-- Irrelevant under C-671/13 point 3: funds used without the investor's consent. -/
  usedWithoutConsent : Bool := false
  /-- Irrelevant under C-671/13 point 2: the claim is excluded from the deposit-guarantee
      scheme. -/
  excludedFromDgs : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(2): the investor's share of a holding: the special share, otherwise an equal split. -/
def Holding.share (h : Holding) : Nat :=
  match h.specialShareBp with
  | some s => h.value * min s 10000 / 10000
  | none => h.value / max h.holders 1

/-- Art. 8(1) second subparagraph: money in a non-Member State currency (not instruments). -/
def Holding.isForeign (h : Holding) : Bool := h.kind == .money && h.nonMemberCurrency

/-- Art. 8(1) second subparagraph: the Member State option for non-Member State currencies. -/
inductive CurrencyOption where
  | cover
  | exclude
  | lower (cap : Nat)
  deriving DecidableEq, Repr

/-- Art. 8(1): whether the option restricts the cover of non-Member State currencies. -/
def CurrencyOption.restricts : CurrencyOption → Bool
  | .cover => false
  | _ => true

/-- Art. 8(1): whether the option grants a lower cover (rather than excluding). -/
def CurrencyOption.isLower : CurrencyOption → Bool
  | .lower _ => true
  | _ => false

/-- Annex I points 1 to 8: the categories that a Member State may exclude or cover less. -/
inductive InvestorCategory where
  /-- Point 1: professional and institutional investors (investment firms, credit and financial
      institutions, insurers, collective-investment undertakings, pension funds, others). -/
  | professional
  /-- Point 2: supranational institutions, government and central administrative authorities. -/
  | government
  /-- Point 3: provincial, regional, local and municipal authorities. -/
  | localAuthority
  /-- Point 4: directors, managers, personally liable members, holders of 5 % or more of the
      capital, statutory auditors, and investors of similar status in the group. -/
  | insider
  /-- Point 5: close relatives and third parties acting for the persons of point 4. -/
  | insiderRelative
  /-- Point 6: other firms in the same group. -/
  | groupFirm
  /-- Point 7: investors responsible for, or who took advantage of, the firm's difficulties. -/
  | responsibleForDifficulties
  /-- Point 8: companies too large for abridged balance sheets (Art. 11 of Directive 78/660). -/
  | largeCompany
  deriving DecidableEq, Repr

/-- Art. 4(2): the treatment of an Annex I category by the Member State. -/
inductive Treatment where
  | full
  | excluded
  | lower (cap : Nat)
  deriving DecidableEq, Repr

/-- Art. 4(1): the minimum cover, ECU 20 000 (one euro for one ECU), in cents. -/
def minimumCover : Nat := EuLaw.Economy.Euro.ecuToEuro 2000000

/-- Art. 4(1): the minimum cover is EUR 20 000. -/
theorem minimumCover_eq : minimumCover = 2000000 := rfl

/-- Arts. 4 and 8: the national options of a scheme. -/
structure Options where
  /-- Art. 4(1), (3): the level of cover per investor, in cents. -/
  cap : Nat := minimumCover
  /-- Art. 4(4): the percentage of the claim covered, in basis points (10000: no limit). -/
  pctBp : Nat := 10000
  /-- Art. 4(2), Annex I: treatment of each category. -/
  annexI : InvestorCategory → Treatment := fun _ => .full
  /-- Art. 8(1) second subparagraph: non-Member State currencies. -/
  nonMemberCurrency : CurrencyOption := .cover

/-- Art. 4(1), (3), (4): the cover is at least EUR 20 000 and the percentage at most 100 %. -/
def Options.valid (o : Options) : Bool := decide (minimumCover ≤ o.cap) && decide (o.pctBp ≤ 10000)

/-- Arts. 2(4), 4(2): an investor, with its Annex I categories and the counterclaims set off. -/
structure Investor where
  /-- Annex I: categories the investor falls in. -/
  categories : List InvestorCategory := []
  /-- Art. 2(4): set-off and counterclaims of the firm, in cents. -/
  setOff : Nat := 0

/-- Art. 8(1): sum of a quantity over the holdings with the same firm. -/
def sumBy (f : Holding → Nat) : List Holding → Nat
  | [] => 0
  | h :: t => f h + sumBy f t

/-- Arts. 1(4), 2(2): the gross claim, before options, exclusions and set-off. -/
def Holding.grossPart (h : Holding) : Nat := if h.inConnection then h.share else 0

/-- Arts. 3, 8(1): the part counted in full in the aggregate claim. -/
def Holding.mainPart (o : Options) (h : Holding) : Nat :=
  if h.inConnection && !h.mlConviction && !(h.isForeign && o.nonMemberCurrency.restricts) then
    h.share else 0

/-- Art. 8(1) second subparagraph: the non-Member State currency part under a lower cover. -/
def Holding.foreignPart (o : Options) (h : Holding) : Nat :=
  if h.inConnection && !h.mlConviction && h.isForeign && o.nonMemberCurrency.isLower then
    h.share else 0

/-- Arts. 1(4), 2(2): the gross claim of the investor on the firm. -/
def grossClaim (hs : List Holding) : Nat := sumBy Holding.grossPart hs

/-- Art. 8(1): the aggregate claim irrespective of accounts, currency and location, with the
    currency option and the Art. 3 exclusion. -/
def aggregate (o : Options) (hs : List Holding) : Nat :=
  sumBy (Holding.mainPart o) hs +
    match o.nonMemberCurrency with
    | .lower k => min k (sumBy (Holding.foreignPart o) hs)
    | _ => 0

/-- Art. 2(4): the eligible claim, net of set-off and counterclaims. -/
def netClaim (o : Options) (inv : Investor) (hs : List Holding) : Nat :=
  aggregate o hs - inv.setOff

/-- Art. 4(4): 90 % of a claim, rounded up to the cent. -/
def ceil90 (c : Nat) : Nat := (c * 9 + 9) / 10

/-- Art. 4(4) second sentence: the payment is at least 90 % of the claim as long as it is below
    the minimum cover: the floor `min (90 % of claim) 20 000`. -/
def art44Floor (c : Nat) : Nat := min (ceil90 c) minimumCover

/-- Art. 4(4) first sentence: a percentage of the claim, rounded down to the cent. -/
def pctOf (pctBp c : Nat) : Nat := c * pctBp / 10000

/-- Art. 4(1), (3), (4): the scheme cover of an eligible claim. -/
def schemeCover (o : Options) (c : Nat) : Nat := min o.cap (max (pctOf o.pctBp c) (art44Floor c))

/-- Art. 4(2), Annex I: the cap that follows from the investor's categories (the scheme cap if
    none is restricted). -/
def annexLimit (o : Options) : List InvestorCategory → Nat
  | [] => o.cap
  | c :: cs =>
    match o.annexI c with
    | .full => annexLimit o cs
    | .excluded => 0
    | .lower k => min k (annexLimit o cs)

/-- Arts. 2(4), 3, 4, 8: the compensation of an investor. -/
def compensation (o : Options) (inv : Investor) (hs : List Holding) : Nat :=
  min (schemeCover o (netClaim o inv hs)) (annexLimit o inv.categories)

/-! ## Theorems on the compensation -/

/-- Helper for Art. 8(1): sums over concatenated lists of accounts. -/
theorem sumBy_append (f : Holding → Nat) (a b : List Holding) :
    sumBy f (a ++ b) = sumBy f a + sumBy f b := by
  induction a with
  | nil => simp [sumBy]
  | cons h t ih => simp only [List.cons_append, sumBy, ih]; omega

/-- Helper for Art. 8(1): a pointwise bound on sums. -/
theorem sumBy_add_le (f g k : Holding → Nat) (hfg : ∀ h, f h + g h ≤ k h) (l : List Holding) :
    sumBy f l + sumBy g l ≤ sumBy k l := by
  induction l with
  | nil => simp [sumBy]
  | cons h t ih => have := hfg h; simp only [sumBy]; omega

/-- Helper for C-671/13: a sum ignores a change of holdings that does not change the summand. -/
theorem sumBy_map (f : Holding → Nat) (g : Holding → Holding) (hfg : ∀ h, f (g h) = f h)
    (l : List Holding) : sumBy f (l.map g) = sumBy f l := by
  induction l with
  | nil => rfl
  | cons h t ih => simp only [List.map_cons, sumBy, ih, hfg]

/-- Helper for Art. 8(1): the counted parts of a holding never exceed its gross part. -/
theorem parts_le_gross (o : Options) (h : Holding) :
    h.mainPart o + h.foreignPart o ≤ h.grossPart := by
  unfold Holding.mainPart Holding.foreignPart Holding.grossPart
  cases o.nonMemberCurrency <;>
    cases h.inConnection <;> cases h.mlConviction <;> cases h.isForeign <;>
    simp [CurrencyOption.restricts, CurrencyOption.isLower]

/-- Art. 8(1): the aggregate claim never exceeds the gross claim. -/
theorem aggregate_le_gross (o : Options) (hs : List Holding) : aggregate o hs ≤ grossClaim hs := by
  have h := sumBy_add_le _ _ _ (parts_le_gross o) hs
  unfold aggregate grossClaim
  split
  · have := Nat.min_le_right ‹Nat› (sumBy (Holding.foreignPart o) hs); omega
  · omega

/-- Art. 8(1): the compensation depends only on the aggregate claim: the order and number of
    accounts does not matter. -/
theorem compensation_append_comm (o : Options) (inv : Investor) (a b : List Holding) :
    compensation o inv (a ++ b) = compensation o inv (b ++ a) := by
  simp only [compensation, netClaim, aggregate, sumBy_append, Nat.add_comm]

/-- C-671/13, points 2 and 3: whether the firm used the funds without consent, or whether the
    claim is excluded from the deposit-guarantee scheme, does not affect the compensation. -/
theorem compensation_ignores_consent_and_dgs (o : Options) (inv : Investor) (hs : List Holding)
    (u d : Bool) :
    compensation o inv (hs.map fun h => { h with usedWithoutConsent := u, excludedFromDgs := d })
      = compensation o inv hs := by
  have e1 : sumBy (Holding.mainPart o)
      (hs.map fun h => { h with usedWithoutConsent := u, excludedFromDgs := d })
      = sumBy (Holding.mainPart o) hs :=
    sumBy_map _ (fun h => { h with usedWithoutConsent := u, excludedFromDgs := d }) (fun _ => rfl) hs
  have e2 : sumBy (Holding.foreignPart o)
      (hs.map fun h => { h with usedWithoutConsent := u, excludedFromDgs := d })
      = sumBy (Holding.foreignPart o) hs :=
    sumBy_map _ (fun h => { h with usedWithoutConsent := u, excludedFromDgs := d }) (fun _ => rfl) hs
  simp only [compensation, netClaim, aggregate, e1, e2]

/-- Art. 4(4): the percentage part never exceeds the claim. -/
theorem pctOf_le (p c : Nat) (hp : p ≤ 10000) : pctOf p c ≤ c := by
  unfold pctOf
  apply Nat.div_le_of_le_mul
  have := Nat.mul_le_mul_left c hp
  rw [Nat.mul_comm 10000 c]
  exact this

/-- Art. 4(4): the floor never exceeds the claim. -/
theorem art44Floor_le (c : Nat) : art44Floor c ≤ c := by
  unfold art44Floor ceil90
  have : (c * 9 + 9) / 10 ≤ c := by omega
  exact Nat.le_trans (Nat.min_le_left _ _) this

/-- Art. 4(4): the floor is at least 90 % of the claim whenever it is below EUR 20 000. -/
theorem art44Floor_ninety (c : Nat) (h : art44Floor c < minimumCover) :
    9 * c ≤ 10 * art44Floor c := by
  unfold art44Floor ceil90 at *
  rw [minimumCover_eq] at *
  omega

/-- Art. 4(4): the scheme cover never exceeds the claim. -/
theorem schemeCover_le_claim (o : Options) (hv : o.valid = true) (c : Nat) :
    schemeCover o c ≤ c := by
  simp only [Options.valid, Bool.and_eq_true, decide_eq_true_eq] at hv
  unfold schemeCover
  exact Nat.le_trans (Nat.min_le_right _ _)
    (Nat.max_le.mpr ⟨pctOf_le _ _ hv.2, art44Floor_le c⟩)

/-- Art. 4(1), (4): the scheme cover is never below `min (90 % of claim) 20 000`. -/
theorem art44Floor_le_schemeCover (o : Options) (hv : o.valid = true) (c : Nat) :
    art44Floor c ≤ schemeCover o c := by
  simp only [Options.valid, Bool.and_eq_true, decide_eq_true_eq] at hv
  unfold schemeCover
  apply Nat.le_min_of_le_of_le
  · exact Nat.le_trans (Nat.min_le_right _ _) hv.1
  · exact Nat.le_max_right _ _

/-- Art. 4(1), (3): the scheme cover never exceeds the level of cover. -/
theorem schemeCover_le_cap (o : Options) (c : Nat) : schemeCover o c ≤ o.cap :=
  Nat.min_le_left _ _

/-- Art. 4: the scheme cover is monotone in the claim. -/
theorem schemeCover_mono (o : Options) {a b : Nat} (h : a ≤ b) :
    schemeCover o a ≤ schemeCover o b := by
  unfold schemeCover art44Floor pctOf ceil90
  have h1 : a * o.pctBp / 10000 ≤ b * o.pctBp / 10000 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  have h2 : (a * 9 + 9) / 10 ≤ (b * 9 + 9) / 10 := by omega
  generalize a * o.pctBp / 10000 = x at h1 ⊢
  generalize b * o.pctBp / 10000 = y at h1 ⊢
  generalize (a * 9 + 9) / 10 = u at h2 ⊢
  generalize (b * 9 + 9) / 10 = v at h2 ⊢
  omega

/-- Art. 4(3): a higher level of cover never lowers the cover. -/
theorem schemeCover_mono_cap (o o' : Options) (hc : o.cap ≤ o'.cap) (hp : o.pctBp = o'.pctBp)
    (c : Nat) : schemeCover o c ≤ schemeCover o' c := by
  unfold schemeCover
  rw [hp]
  generalize max (pctOf o'.pctBp c) (art44Floor c) = m
  omega

/-- Art. 4(1): without the percentage option the cover is the claim up to the level of cover. -/
theorem schemeCover_full (o : Options) (hp : o.pctBp = 10000) (c : Nat) :
    schemeCover o c = min o.cap c := by
  unfold schemeCover pctOf
  rw [hp, Nat.mul_div_cancel c (by decide : 0 < 10000)]
  have := art44Floor_le c
  rw [Nat.max_eq_left this]

/-- Helper for Art. 4(2): the Annex I limit never exceeds the level of cover. -/
theorem annexLimit_le_cap (o : Options) (cs : List InvestorCategory) : annexLimit o cs ≤ o.cap := by
  induction cs with
  | nil => exact Nat.le_refl _
  | cons c cs ih =>
    simp only [annexLimit]
    split
    · exact ih
    · exact Nat.zero_le _
    · exact Nat.le_trans (Nat.min_le_right _ _) ih

/-- Art. 4(2), Annex I: an investor in an excluded category receives nothing. -/
theorem annexLimit_excluded (o : Options) (c : InvestorCategory) (hc : o.annexI c = .excluded) :
    ∀ cs, c ∈ cs → annexLimit o cs = 0
  | [], h => by cases h
  | d :: ds, h => by
    simp only [annexLimit]
    cases List.mem_cons.mp h with
    | inl he => subst he; simp [hc]
    | inr ht =>
      have := annexLimit_excluded o c hc ds ht
      split <;> simp [this]

/-- Arts. 2(4), 4(4), 8(1): the compensation never exceeds the investor's claim. -/
theorem compensation_le_claim (o : Options) (hv : o.valid = true) (inv : Investor)
    (hs : List Holding) : compensation o inv hs ≤ netClaim o inv hs :=
  Nat.le_trans (Nat.min_le_left _ _) (schemeCover_le_claim o hv _)

/-- Arts. 2(4), 4, 8(1): the compensation never exceeds the gross claim. -/
theorem compensation_le_gross (o : Options) (hv : o.valid = true) (inv : Investor)
    (hs : List Holding) : compensation o inv hs ≤ grossClaim hs := by
  have h1 := compensation_le_claim o hv inv hs
  have h2 := aggregate_le_gross o hs
  unfold netClaim at h1
  omega

/-- Art. 4(1), (4): for an investor in no restricted Annex I category, the compensation is never
    below `min (90 % of the eligible claim) 20 000`. -/
theorem floor_le_compensation (o : Options) (hv : o.valid = true) (inv : Investor)
    (hs : List Holding) (hA : annexLimit o inv.categories = o.cap) :
    art44Floor (netClaim o inv hs) ≤ compensation o inv hs := by
  unfold compensation
  rw [hA, Nat.min_eq_left (schemeCover_le_cap o _)]
  exact art44Floor_le_schemeCover o hv _

/-- Art. 4(1), (4): the same bound with the 90 % rounded down, as `min (claim × 90 %) 20 000`. -/
theorem ninety_or_minimum (o : Options) (hv : o.valid = true) (inv : Investor)
    (hs : List Holding) (hA : annexLimit o inv.categories = o.cap) :
    min (netClaim o inv hs * 9 / 10) minimumCover ≤ compensation o inv hs := by
  have h := floor_le_compensation o hv inv hs hA
  unfold art44Floor ceil90 at h
  rw [minimumCover_eq] at *
  generalize netClaim o inv hs = c at h ⊢
  generalize compensation o inv hs = x at h ⊢
  omega

/-- Art. 4(1): without the percentage option and Annex I restrictions, the compensation is at
    least `min claim 20 000`. -/
theorem minimum_without_percentage (o : Options) (hv : o.valid = true) (hp : o.pctBp = 10000)
    (inv : Investor) (hs : List Holding) (hA : annexLimit o inv.categories = o.cap) :
    min (netClaim o inv hs) minimumCover ≤ compensation o inv hs := by
  simp only [Options.valid, Bool.and_eq_true, decide_eq_true_eq] at hv
  unfold compensation
  rw [hA, Nat.min_eq_left (schemeCover_le_cap o _), schemeCover_full o hp]
  generalize netClaim o inv hs = c
  have := hv.1
  omega

/-- Art. 4(2), Annex I: an investor in an excluded category receives nothing. -/
theorem excluded_category_zero (o : Options) (inv : Investor) (hs : List Holding)
    (c : InvestorCategory) (hc : o.annexI c = .excluded) (hm : c ∈ inv.categories) :
    compensation o inv hs = 0 := by
  unfold compensation
  rw [annexLimit_excluded o c hc _ hm]
  exact Nat.min_zero _

/-- Art. 4(4): a flat percentage below 90 % (here 80 % of a EUR 10 000 claim) breaches the
    second sentence, which is why `schemeCover` includes the floor. -/
theorem flat_eighty_breaches :
    min minimumCover (pctOf 8000 (eur 10000)) < art44Floor (eur 10000) := by decide

/-- Art. 4(4): with an 80 % option, the 90 % floor applies to a EUR 10 000 claim, and 80 %
    applies to a EUR 100 000 claim above the minimum (EUR 80 000 with a EUR 100 000 cap). -/
theorem eighty_percent_tiers :
    schemeCover { cap := eur 100000, pctBp := 8000 } (eur 10000) = eur 9000 ∧
    schemeCover { cap := eur 100000, pctBp := 8000 } (eur 100000) = eur 80000 := by decide

/-- Art. 4(1) with Annex I: the lower bound fails when a category is given a lower cover
    (counterexample: lower cover of EUR 5 000 on a EUR 50 000 claim). -/
theorem lower_category_counterexample :
    compensation { annexI := fun _ => .lower (eur 5000) } { categories := [.largeCompany] }
      [{ kind := .money, value := eur 50000 }] = eur 5000 := by decide

/-- Art. 8(1): the lower bound fails when non-Member State currencies are excluded
    (counterexample: USD 30 000 deposited, nothing paid). -/
theorem foreign_currency_counterexample :
    compensation { nonMemberCurrency := .exclude } {}
      [{ kind := .money, value := eur 30000, nonMemberCurrency := true }] = 0 := by decide

/-- Art. 8(1): the option does not apply to instruments: foreign-currency securities count. -/
theorem foreign_instruments_counted :
    compensation { nonMemberCurrency := .exclude } {}
      [{ kind := .instrument, value := eur 30000, nonMemberCurrency := true }] = eur 20000 := by
  decide

/-- Art. 3: the claims of convicted transactions are excluded (counterexample to the bound on the
    gross claim). -/
theorem conviction_counterexample :
    compensation {} {} [{ kind := .money, value := eur 30000, mlConviction := true }] = 0 := by
  decide

/-- Art. 4(1), non-vacuity: the default scheme is valid and pays EUR 20 000 on a EUR 50 000
    claim. -/
theorem default_scheme_pays : ({} : Options).valid = true ∧
    compensation {} {} [{ kind := .money, value := eur 50000 }] = eur 20000 := by decide

/-! ## Transitional minimum (Art. 4(1) second subparagraph, spent) -/

/-- Art. 4(1) second subparagraph: until 31 December 1999 a Member State could retain a lower
    level of at least ECU 15 000 (`retained`, in cents). -/
def minimumCoverOn (d : Date) (retained : Option Nat) : Nat :=
  match retained with
  | some l =>
    if d.toDays ≤ transitionalEnd.toDays ∧ EuLaw.Economy.Euro.ecuToEuro 1500000 ≤ l ∧
        l < minimumCover then l else minimumCover
  | none => minimumCover

/-- Art. 4(1): from 1 January 2000 the minimum is ECU 20 000 everywhere. -/
theorem minimumCoverOn_after_1999 (d : Date) (r : Option Nat)
    (h : transitionalEnd.toDays < d.toDays) : minimumCoverOn d r = minimumCover := by
  cases r with
  | none => rfl
  | some l =>
    simp only [minimumCoverOn]
    split
    · rename_i hc; omega
    · rfl

/-- Art. 4(1): the transitional level was never below ECU 15 000. -/
theorem minimumCoverOn_ge (d : Date) (r : Option Nat) : 1500000 ≤ minimumCoverOn d r := by
  cases r with
  | none => show 1500000 ≤ minimumCover; decide
  | some l =>
    simp only [minimumCoverOn]
    split
    · rename_i hc; exact hc.2.1
    · decide

/-! ## Joint business and entitlement (Art. 8(2), (3)) -/

/-- Art. 8(2) third subparagraph: covers paid for the claim of a partnership without legal
    personality: one cover if the Member State aggregates, otherwise one per member on equal
    shares. -/
def partnershipCovers (o : Options) (aggregateOption : Bool) (claim members : Nat) : List Nat :=
  if aggregateOption || members ≤ 1 then [schemeCover o claim]
  else List.replicate members (schemeCover o (claim / members))

/-- Art. 8(3): who receives the compensation. -/
inductive Payee where
  | investor
  | absolutelyEntitledPerson
  deriving DecidableEq, Repr

/-- Art. 8(3): the facts on entitlement. -/
structure Entitlement where
  /-- The investor is absolutely entitled to the sums or securities. -/
  investorAbsolutelyEntitled : Bool
  /-- The person absolutely entitled has been or can be identified before the trigger date. -/
  identifiedBeforeTrigger : Bool
  /-- The investor is a collective-investment undertaking (third subparagraph). -/
  collectiveInvestmentUndertaking : Bool
  deriving DecidableEq, Repr

/-- Art. 8(3): the person absolutely entitled receives the compensation if identified in time,
    except for collective-investment undertakings. -/
def payee (e : Entitlement) : Payee :=
  if !e.investorAbsolutelyEntitled && e.identifiedBeforeTrigger &&
      !e.collectiveInvestmentUndertaking then .absolutelyEntitledPerson else .investor

/-- Art. 8(3) third subparagraph: a collective-investment undertaking is always the payee. -/
theorem ciu_is_payee (a i : Bool) : payee ⟨a, i, true⟩ = .investor := by
  cases a <;> cases i <;> rfl

/-! ## Membership, exclusion and withdrawal (Arts. 5, 6, 7(2)) -/

/-- Arts. 5(2), 7(2): the earliest date on which an exclusion may take effect, 12 months after
    the notice. -/
def earliestExclusion (notice : Date) : Date := notice.addMonths 12

/-- Art. 5(2): the steps of an exclusion of a member. -/
structure Exclusion where
  /-- National law permits the exclusion of a member. -/
  nationalLawPermits : Bool
  /-- Express consent of the competent authorities to the notice. -/
  consentToNotice : Bool
  /-- Express consent again to the exclusion. -/
  consentToExclusion : Bool
  /-- The firm has still not met its obligations at the expiry of the notice. -/
  stillInBreach : Bool
  /-- Date of the notice. -/
  notice : Date
  /-- Date the exclusion takes effect. -/
  exclusion : Date
  deriving DecidableEq, Repr

/-- Art. 5(2): the exclusion is lawful. -/
def Exclusion.lawful (x : Exclusion) : Bool :=
  x.nationalLawPermits && x.consentToNotice && x.consentToExclusion && x.stillInBreach &&
    decide ((earliestExclusion x.notice).toDays ≤ x.exclusion.toDays)

/-- Art. 5(2): a lawful exclusion never precedes the notice. -/
theorem exclusion_after_notice (x : Exclusion) (hn : x.notice.Valid) (h : x.lawful = true) :
    x.notice.toDays ≤ x.exclusion.toDays := by
  simp only [Exclusion.lawful, Bool.and_eq_true, decide_eq_true_eq] at h
  have := Date.toDays_le_addMonths hn 12
  unfold earliestExclusion at h
  omega

/-- Arts. 5(3), (4): what happens to an excluded firm. -/
inductive FirmFate where
  | continuesUnderAlternative
  | authorisationWithdrawn
  deriving DecidableEq, Repr

/-- Art. 5(3), (4): the firm continues only with equivalent alternative arrangements made before
    the exclusion, national law permitting and with consent; otherwise the authorisation is
    withdrawn forthwith. -/
def fateAfterExclusion (equivalentAlternative nationalLaw consent : Bool) : FirmFate :=
  if equivalentAlternative && nationalLaw && consent then .continuesUnderAlternative
  else .authorisationWithdrawn

/-- Arts. 5(2) and 6: business transacted up to the exclusion and up to the withdrawal of the
    authorisation stays covered. -/
def firmBusinessCovered (exclusion withdrawal : Option Date) (t : Date) : Bool :=
  (match exclusion with
    | none => true
    | some e => decide (t.toDays ≤ e.toDays)) &&
  (match withdrawal with
    | none => true
    | some w => decide (t.toDays ≤ w.toDays))

/-- Arts. 5(2), 6: if a transaction is covered, every earlier one is. -/
theorem firmBusinessCovered_antitone {ex wd : Option Date} {t1 t2 : Date}
    (h : t1.toDays ≤ t2.toDays) (hc : firmBusinessCovered ex wd t2 = true) :
    firmBusinessCovered ex wd t1 = true := by
  cases ex <;> cases wd <;>
    simp only [firmBusinessCovered, Bool.and_eq_true, decide_eq_true_eq, Bool.true_and,
      Bool.and_true] at hc ⊢ <;> omega

/-- Art. 7(2): the supplementary cover of an excluded branch covers business transacted before
    the date of exclusion. -/
def branchSupplementCovered (exclusion : Option Date) (t : Date) : Bool :=
  match exclusion with
  | none => true
  | some e => decide (t.toDays < e.toDays)

/-! ## Branches and topping-up (Art. 7(1), Annex II) -/

/-- Art. 7(1) third subparagraph: the host Member State must offer a supplementary scheme when
    its level or scope of cover exceeds the home Member State's. -/
def hostOffersMore (homeLevel hostLevel : Nat) (hostWiderScope : Bool) : Bool :=
  decide (homeLevel < hostLevel) || hostWiderScope

/-- Annex II(d): the host scheme's liability, the excess of its cover over the home cover,
    whether or not the home scheme actually pays. -/
def topUp (homeCover hostCover : Nat) : Nat := hostCover - homeCover

/-- Art. 7(1): the total received by an investor at a branch (home cover plus the supplement if
    the branch joined the host scheme). -/
def branchInvestorTotal (homeCover hostCover : Nat) (joined : Bool) : Nat :=
  homeCover + if joined then topUp homeCover hostCover else 0

/-- Art. 7(1), Annex II(d): with topping-up the investor receives the better of the two covers. -/
theorem topUp_total (home host : Nat) :
    branchInvestorTotal home host true = max home host := by
  simp only [branchInvestorTotal, topUp, ite_true]
  rw [Nat.max_def]
  split <;> omega

/-- Annex II(d): no supplement is due when the host cover is not higher. -/
theorem topUp_zero (home host : Nat) (h : host ≤ home) : topUp home host = 0 := by
  unfold topUp; omega

/-- Art. 7(1) second subparagraph (spent): until 31 December 1999 the cover at a branch could not
    exceed the host scheme's. -/
def branchCoverOn (d : Date) (homeCover hostCover : Nat) : Nat :=
  if d.toDays ≤ transitionalEnd.toDays then min homeCover hostCover else homeCover

/-- Art. 7(1): from 1 January 2000 the home cover is exported in full. -/
theorem branchCover_after_1999 (d : Date) (home host : Nat)
    (h : transitionalEnd.toDays < d.toDays) : branchCoverOn d home host = home := by
  unfold branchCoverOn
  split
  · omega
  · rfl

/-! ## Time limits (Art. 9) -/

/-- Art. 9(1): the earliest day on which a claims period fixed by the scheme may end: five months
    from the determination or ruling, or from its publication (`start`). -/
def claimsPeriodMinEnd (hol : List Date) (start : Date) : Nat := periodEnd hol start (.months 5)

/-- Art. 9(1): a fixed claims period ending on `fixedEnd` is lawful. -/
def claimsPeriodValid (hol : List Date) (start fixedEnd : Date) : Bool :=
  decide (claimsPeriodMinEnd hol start ≤ fixedEnd.toDays)

/-- Art. 9(1) second subparagraph: a claim is time-barred only if submitted after the end of the
    period and the investor was able to assert the right in time. -/
def claimTimeBarred (fixedEnd : Option Date) (submitted : Date) (unableInTime : Bool) : Bool :=
  match fixedEnd with
  | none => false
  | some e => decide (e.toDays < submitted.toDays) && !unableInTime

/-- Art. 9(1) second subparagraph: an investor unable to claim in time is never barred. -/
theorem unable_never_barred (e : Option Date) (s : Date) : claimTimeBarred e s true = false := by
  cases e <;> simp [claimTimeBarred]

/-- Art. 9(1): the claims period always ends after its starting date. -/
theorem start_le_claimsPeriodMinEnd (hol : List Date) (start : Date) (hs : start.Valid) :
    start.toDays ≤ claimsPeriodMinEnd hol start := by
  have h1 := lastDay_le_periodEnd hol start (.months 5)
  have h2 := Date.toDays_le_addMonths hs 5
  simp only [Period.lastDay] at h1
  unfold claimsPeriodMinEnd
  omega

/-- Art. 9(2): the payment deadline, three months from the establishment of eligibility and
    amount (day number). -/
def paymentDeadline (hol : List Date) (established : Date) : Nat :=
  periodEnd hol established (.months 3)

/-- Art. 9(2) second subparagraph: the deadline after an extension of `ext` months, at most
    three, from the end of the first period. -/
def extendedPaymentDeadline (hol : List Date) (established : Date) (ext : Nat) : Nat :=
  if ext = 0 then paymentDeadline hol established
  else periodEnd hol (Date.ofDays (paymentDeadline hol established)) (.months (min ext 3))

/-- Art. 9(2): an extension is allowed only in wholly exceptional circumstances and special
    cases, on application to the competent authorities, for at most three months. -/
def extensionAllowed (exceptional applied : Bool) (ext : Nat) : Bool :=
  exceptional && applied && decide (ext ≤ 3)

/-- Art. 9(2): payment is never due before the establishment of the claim. -/
theorem established_le_paymentDeadline (hol : List Date) (e : Date) (he : e.Valid) :
    e.toDays ≤ paymentDeadline hol e := by
  have h1 := lastDay_le_periodEnd hol e (.months 3)
  have h2 := Date.toDays_le_addMonths he 3
  simp only [Period.lastDay] at h1
  unfold paymentDeadline
  omega

/-- Art. 9(2): an extension never shortens the deadline. -/
theorem paymentDeadline_le_extended (hol : List Date) (e : Date) (k : Nat) :
    paymentDeadline hol e ≤ extendedPaymentDeadline hol e k := by
  unfold extendedPaymentDeadline
  split
  · exact Nat.le_refl _
  · have h1 := (Date.ofDays_spec (paymentDeadline hol e)).2
    have h2 := Date.toDays_le_addMonths (Date.ofDays_valid (paymentDeadline hol e)) (min k 3)
    have h3 := lastDay_le_periodEnd hol (Date.ofDays (paymentDeadline hol e)) (.months (min k 3))
    simp only [Period.lastDay] at h3
    omega

/-- Art. 9(2): extensions beyond three months count as three. -/
theorem extension_capped (hol : List Date) (e : Date) (k : Nat) (hk : 3 ≤ k) :
    extendedPaymentDeadline hol e k = extendedPaymentDeadline hol e 3 := by
  unfold extendedPaymentDeadline
  have : min k 3 = 3 := Nat.min_eq_right hk
  rw [this]
  simp only [show (3 : Nat) = 0 ↔ False from by decide, ite_false]
  split
  · omega
  · rfl

/-- Art. 9(3): payment may be suspended while an investor is charged with a money-laundering
    offence and judgment is pending. -/
def paymentMaySuspend (charged judgmentGiven : Bool) : Bool := charged && !judgmentGiven

/-! ## Information and subrogation (Arts. 10 to 12) -/

/-- Art. 10: the information duties of an investment firm (Boolean inputs). -/
structure Information where
  /-- Art. 10(1): identification of the scheme or alternative arrangement. -/
  schemeIdentified : Bool
  /-- Art. 10(1): provisions, amount and scope of the cover, in a readily comprehensible way. -/
  amountAndScope : Bool
  /-- Art. 10(1) second subparagraph: conditions and formalities on request. -/
  onRequest : Bool
  /-- Art. 10(2): in the official language(s) of the Member State of the branch. -/
  officialLanguage : Bool
  /-- Art. 10(3): advertising within the national limits. -/
  advertisingWithinLimits : Bool
  deriving DecidableEq, Repr

/-- Art. 10: all information duties are met. -/
def Information.compliant (i : Information) : Bool :=
  i.schemeIdentified && i.amountAndScope && i.onRequest && i.officialLanguage &&
    i.advertisingWithinLimits

/-- Art. 11(1): a Member State may require a branch of a third-country firm to join a local
    scheme when it lacks equivalent cover. -/
def thirdCountryBranchMustJoin (equivalentCover memberStateRequires : Bool) : Bool :=
  !equivalentCover && memberStateRequires

/-- Art. 12: the scheme is subrogated in liquidation proceedings for an amount equal to its
    payment; the investor keeps the rest of the claim. -/
def residualClaim (claim paid : Nat) : Nat := claim - paid

/-- Art. 12: payment plus residual claim equals the claim when the payment does not exceed it. -/
theorem subrogation_split (claim paid : Nat) (h : paid ≤ claim) :
    paid + residualClaim claim paid = claim := by
  unfold residualClaim; omega

/-- Art. 18 of 31997L0009: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art18Addressees : List String := ["Member States"]

end EuLaw.Finance.InvestorCompensation

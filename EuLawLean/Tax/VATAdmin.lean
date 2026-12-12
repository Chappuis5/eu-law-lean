import EuLawLean.Tax.VAT.Basic
import EuLawLean.Tax.VAT.PlaceOfSupply
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments

/-!
# VAT administration: refunds (Directive 2008/9/EC), administrative cooperation (Regulation (EU)
# No 904/2010) and the VAT Implementing Regulation (EU) No 282/2011

Texts used (retrieved from CELLAR on 10 December 2026):

* Council Directive 2008/9/EC of 12 February 2008 laying down detailed rules for the refund of
  VAT, provided for in Directive 2006/112/EC, to taxable persons not established in the Member
  State of refund but established in another Member State (OJ L 44, 20.2.2008, p. 23),
  consolidated version 02008L0009-20101001. Its only amendment is Council Directive 2010/66/EU
  (OJ L 275, 20.10.2010, p. 1: applications for refund periods in 2009 until 31 March 2011).
  In force; it replaced the Eighth Directive 79/1072/EEC from 1 January 2010 (Art. 28).
* Council Regulation (EU) No 904/2010 of 7 October 2010 on administrative cooperation and
  combating fraud in the field of VAT (OJ L 268, 12.10.2010, p. 1), consolidated version
  02010R0904-20250414 (last amendment included: Regulation (EU) 2025/517, ViDA, Art. 1). Not yet
  consolidated: Council Regulation (EU) 2025/517 Arts. 2 to 5 (applicable from 1 July 2028,
  1 July 2029, 1 July 2030 and 1 July 2032: central VIES, transfer-of-own-goods scheme,
  Art. 28a platform data), and Council Regulation (EU) 2026/1743 of 10 July 2026 (OJ L,
  2026/1743, 27.7.2026: EPPO and OLAF access, new Arts. 49a and 49b, Art. 36(2a) to (2e);
  applicable from 17 August 2027, Art. 1(3) from 1 July 2030). In force.
* Council Implementing Regulation (EU) No 282/2011 of 15 March 2011 laying down implementing
  measures for Directive 2006/112/EC (OJ L 77, 23.3.2011, p. 1), consolidated version
  02011R0282-20250414 (last amendment included: Implementing Regulation (EU) 2025/518, Art. 1(2)
  to (7)). Not yet consolidated: the rest of 2025/518 (from 1 July 2028: Art. 28a platforms
  ("facilitates"), transfer-of-own-goods scheme) and Implementing Regulation (EU) 2025/428
  (electronic exemption certificate, from 1 July 2031 and 1 July 2032). In force.
* Directive 2006/112/EC, Arts. 243a to 243d (inserted by Directive (EU) 2020/284, applicable
  from 1 January 2024), for the payment data that feed CESOP (Reg 904/2010 Arts. 24a to 24f,
  inserted by Regulation (EU) 2020/283).

Case law used: C-294/11 Elsacom (the refund deadline is a preclusive time limit; decided on the
Eighth Directive, the reasoning carries over to Art. 15 of Directive 2008/9); C-605/12 Welmory,
C-547/18 Dong Yang Electronics and C-333/20 Berlin Chemie A. Menarini (fixed establishment: own
permanent human and technical resources able to receive and use the service; a subsidiary is not
by that fact alone a fixed establishment of its parent).

Units: amounts in whole euros unless the name says `Cents`; dates are `EuLaw.Time.Date`, and
deadlines are day numbers (`Date.toDays`) or dates as stated. Working days use
`EuLaw.Institutions.AccessToDocuments.addWorkingDays` with the holidays of the Member State
concerned as a parameter.
-/

namespace EuLaw.Tax.VATAdmin

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Tax.VAT
open EuLaw.Institutions.AccessToDocuments (addWorkingDays le_addWorkingDays)

/-! ## Calendar helpers -/

/-- Day `k` of the `n`-th month after the month of `d` (`n = 0`: the month of `d`). -/
def dayOfMonthAfter (d : Date) (n k : Nat) : Date :=
  let idx := d.year * 12 + (d.month - 1) + n
  ⟨idx / 12, idx % 12 + 1, k⟩

/-- The last day of the `n`-th month after the month of `d`. -/
def lastDayOfMonthAfter (d : Date) (n : Nat) : Date :=
  let idx := d.year * 12 + (d.month - 1) + n
  ⟨idx / 12, idx % 12 + 1, daysInMonth (idx / 12) (idx % 12 + 1)⟩

/-- First day of the month following the month of `d`. -/
def nextMonthStart (d : Date) : Date := dayOfMonthAfter d 1 1

/-- First day of the last month of the calendar quarter containing `d`. -/
def quarterLastMonth (d : Date) : Date := ⟨d.year, (d.month - 1) / 3 * 3 + 3, 1⟩

/-- Last day of the calendar quarter containing `d`. -/
def quarterEnd (d : Date) : Date := lastDayOfMonthAfter (quarterLastMonth d) 0

/-- First day of the calendar quarter following the one containing `d`. -/
def nextQuarterStart (d : Date) : Date := dayOfMonthAfter (quarterLastMonth d) 1 1

private theorem key_step (ia ib da db : Nat) (h : ia < ib) (ha : da ≤ 31) :
    ia / 12 * 10000 + (ia % 12 + 1) * 100 + da ≤ ib / 12 * 10000 + (ib % 12 + 1) * 100 + db := by
  omega

/-- A period of more months never ends earlier (`Date.addMonths`, Reg 1182/71 Art. 3(2)(c)). -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    d.addMonths m ≤ d.addMonths n := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
  rcases Nat.lt_or_eq_of_le h with h | h
  · obtain ⟨_, _, _, _, h5⟩ := hd
    have := daysInMonth_le d.year d.month
    simp only [Date.addMonths, Date.key]
    have hi : d.year * 12 + (d.month - 1) + m < d.year * 12 + (d.month - 1) + n := by omega
    generalize d.year * 12 + (d.month - 1) + m = ia at *
    generalize d.year * 12 + (d.month - 1) + n = ib at *
    exact key_step ia ib _ _ hi (Nat.le_trans (Nat.min_le_left _ _) (by omega))
  · rw [h]; exact Nat.le_refl _

/-! # Part I. Directive 2008/9/EC: refund of VAT to taxable persons established in another
Member State -/

/-! ## Which regime (Art. 28) -/

/-- The refund regime applicable to an application. -/
inductive RefundRegime where
  /-- Eighth Directive 79/1072/EEC: applications submitted before 1 January 2010 (Art. 28(2)). -/
  | eighthDirective
  /-- Directive 2008/9/EC: applications submitted after 31 December 2009 (Art. 28(1)). -/
  | dir2008_9
  deriving DecidableEq, Repr

/-- Art. 28: the regime by date of submission. -/
def regime (submitted : Date) : RefundRegime :=
  if submitted.toDays ≤ (⟨2009, 12, 31⟩ : Date).toDays then .eighthDirective else .dir2008_9

/-! ## Scope (Arts. 2 to 4) and the Member State of establishment's filter (Art. 18) -/

/-- The applicant's situation during the refund period. -/
structure Applicant where
  /-- Art. 3(a): it had in the Member State of refund its seat of economic activity, a fixed
      establishment from which business transactions were effected or, failing those, its
      domicile or normal place of residence. -/
  establishedInRefundMS : Bool := false
  /-- Art. 3(b): it supplied goods or services deemed supplied in the Member State of refund,
      other than (i) exempt transport and ancillary services (Arts. 144, 146, 148, 149, 151, 153,
      159, 160 of Directive 2006/112) and (ii) supplies where the customer is liable for the VAT
      (Arts. 194 to 197 and 199). -/
  otherSuppliesInRefundMS : Bool := false
  /-- Art. 2(1): it is established in another Member State. -/
  establishedInOtherMS : Bool := true
  /-- Art. 18(1)(a): it is a taxable person for VAT in the Member State of establishment. -/
  taxableInEstablishmentMS : Bool := true
  /-- Art. 18(1)(b): it makes only exempt supplies without right of deduction (Arts. 132, 135,
      136, 371, 374 to 377, 378(2)(a), 379(2), 380 to 390). -/
  onlyExemptWithoutDeduction : Bool := false
  /-- Art. 18(1)(c): it is covered by the small enterprise exemption (Arts. 284 to 287, which
      Directive (EU) 2020/285 rewrote from 1 January 2025). -/
  smallEnterpriseExempt : Bool := false
  /-- Art. 18(1)(d): it is covered by the flat-rate scheme for farmers (Arts. 296 to 305). -/
  flatRateFarmer : Bool := false
  deriving Repr

/-- Arts. 2(1) and 3: the Directive applies to the applicant. -/
def Applicant.inScope (a : Applicant) : Bool :=
  a.establishedInOtherMS && !a.establishedInRefundMS && !a.otherSuppliesInRefundMS

/-- Art. 18(1): the Member State of establishment does not forward the application. -/
def Applicant.blockedByEstablishmentMS (a : Applicant) : Bool :=
  !a.taxableInEstablishmentMS || a.onlyExemptWithoutDeduction || a.smallEnterpriseExempt
    || a.flatRateFarmer

/-- Arts. 3 and 18 together: the application can reach the Member State of refund. -/
def Applicant.eligible (a : Applicant) : Bool := a.inScope && !a.blockedByEstablishmentMS

/-- Art. 4: amounts of VAT outside the Directive. -/
structure InvoiceFlags where
  /-- Art. 4(a): incorrectly invoiced under the law of the Member State of refund. -/
  incorrectlyInvoiced : Bool := false
  /-- Art. 4(b): invoiced on a supply that is or may be exempt under Art. 138 or
      Art. 146(1)(b) of Directive 2006/112 (intra-Community supply, export). -/
  exemptSupply : Bool := false
  deriving Repr

/-- Art. 4: the invoice can found a refund under the Directive. -/
def InvoiceFlags.refundable (f : InvoiceFlags) : Bool := !f.incorrectlyInvoiced && !f.exemptSupply

/-! ## Amount refundable (Arts. 5 and 6) -/

/-- Art. 5 and Art. 6 second paragraph: the refundable VAT on one invoice, in cents. The VAT
    deductible under the law of the Member State of refund (`deductibleCents`, Art. 5) is limited
    to the proportion attributable to transactions giving a right of deduction in the Member State
    of establishment (Art. 173 of Directive 2006/112, a whole percentage after the rounding up of
    Art. 175(1)). Rounded down to the cent (assumption: rounding is not harmonised). -/
def refundableCents (deductibleCents proportionPct : Nat) : Nat :=
  deductibleCents * min proportionPct 100 / 100

/-- Art. 6: the refund never exceeds the VAT deductible in the Member State of refund. -/
theorem refundableCents_le (v p : Nat) : refundableCents v p ≤ v := by
  unfold refundableCents
  have : v * min p 100 ≤ v * 100 := Nat.mul_le_mul_left _ (Nat.min_le_right _ _)
  exact (Nat.div_le_iff_le_mul_add_pred (by decide)).2 (by omega)

/-- Art. 6 first sentence: a fully taxable applicant recovers the whole deductible VAT. -/
theorem refundableCents_full (v : Nat) : refundableCents v 100 = v := by
  simp [refundableCents]

/-- Art. 6: an applicant with only exempt transactions (proportion 0) recovers nothing. -/
theorem refundableCents_zero (v : Nat) : refundableCents v 0 = 0 := by
  simp [refundableCents]

/-- A higher deductible proportion never lowers the refund. -/
theorem refundableCents_mono (v : Nat) {p q : Nat} (h : p ≤ q) :
    refundableCents v p ≤ refundableCents v q := by
  unfold refundableCents
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  omega

/-! ## Contents of the application (Arts. 8 to 11) -/

/-- Art. 9(1): codes for the nature of the goods and services acquired. -/
inductive ExpenseCode where
  | fuel | hiringOfTransport | transportExpenditure | tolls | travel | accommodation
  | foodDrinkRestaurant | fairsAndExhibitions | luxuriesEntertainment | other
  deriving DecidableEq, Repr

/-- Art. 9(1): the numeric code. -/
def ExpenseCode.number : ExpenseCode → Nat
  | .fuel => 1 | .hiringOfTransport => 2 | .transportExpenditure => 3 | .tolls => 4
  | .travel => 5 | .accommodation => 6 | .foodDrinkRestaurant => 7 | .fairsAndExhibitions => 8
  | .luxuriesEntertainment => 9 | .other => 10

/-- Art. 9(1) last sentence: with code 10 the nature of the goods or services must be stated. -/
def ExpenseCode.needsDescription (c : ExpenseCode) : Bool := c == .other

/-- Art. 9(1): the codes are 1 to 10 and distinct. -/
theorem ExpenseCode.number_injective (a b : ExpenseCode) (h : a.number = b.number) : a = b := by
  cases a <;> cases b <;> simp_all [ExpenseCode.number]

/-- Art. 10: invoice threshold above which a copy may be required: EUR 1 000. -/
def copyThreshold : Nat := 1000

/-- Art. 10: invoice threshold for fuel: EUR 250. -/
def copyThresholdFuel : Nat := 250

/-- Art. 10: the Member State of refund may require an electronic copy of the invoice or import
    document with taxable amount `taxableAmount` (EUR, "1 000 or more"). Art. 20(1) third
    subparagraph: with reasonable doubts it may ask for any invoice, whatever the amount. -/
def copyMayBeRequired (taxableAmount : Nat) (fuel reasonableDoubts : Bool) : Bool :=
  reasonableDoubts || decide ((if fuel then copyThresholdFuel else copyThreshold) ≤ taxableAmount)

/-- Art. 10: the fuel threshold is lower, so a fuel invoice can be called for whenever any other
    invoice of the same amount could. -/
theorem copyMayBeRequired_fuel {a : Nat} {d : Bool} (h : copyMayBeRequired a false d = true) :
    copyMayBeRequired a true d = true := by
  cases d <;> simp_all [copyMayBeRequired, copyThreshold, copyThresholdFuel] <;> omega

/-! ## Refund period and minimum amounts (Arts. 16 and 17) -/

/-- A refund period: calendar months `firstMonth` to `lastMonth` of `year`. -/
structure RefundPeriod where
  year : Nat
  firstMonth : Nat
  lastMonth : Nat
  deriving DecidableEq, Repr

/-- Number of months in the period. -/
def RefundPeriod.months (p : RefundPeriod) : Nat := p.lastMonth + 1 - p.firstMonth

/-- The period is the calendar year or ends with it ("the remainder of a calendar year"). -/
def RefundPeriod.endsYear (p : RefundPeriod) : Bool := p.lastMonth == 12

/-- Art. 16: at most one calendar year, at least three calendar months, unless the period is the
    remainder of a calendar year. -/
def RefundPeriod.valid (p : RefundPeriod) : Bool :=
  decide (1 ≤ p.firstMonth) && decide (p.firstMonth ≤ p.lastMonth) && decide (p.lastMonth ≤ 12)
    && (decide (3 ≤ p.months) || p.endsYear)

/-- Art. 17: minimum amount of VAT applied for, in euros: EUR 400 for a period of three months or
    more but less than a calendar year; EUR 50 for a calendar year or the remainder of a calendar
    year. Assumption (Commission and national practice, e.g. the German BZSt): a period of three
    months or more ending on 31 December is "the remainder of a calendar year", so EUR 50. -/
def RefundPeriod.minAmount (p : RefundPeriod) : Nat := if p.endsYear then 50 else 400

/-- Art. 17: the amount applied for reaches the minimum. -/
def RefundPeriod.amountSufficient (p : RefundPeriod) (vatApplied : Nat) : Bool :=
  decide (p.minAmount ≤ vatApplied)

/-- Art. 15(1): last day for submitting the application to the Member State of establishment:
    30 September of the calendar year following the refund period; for refund periods in 2009,
    31 March 2011 (second subparagraph, inserted by Directive 2010/66/EU). -/
def RefundPeriod.deadline (p : RefundPeriod) : Date :=
  if p.year = 2009 then ⟨2011, 3, 31⟩ else ⟨p.year + 1, 9, 30⟩

/-- Art. 15(1): submitted in time and complete (all the information under Arts. 8, 9 and 11;
    otherwise it is not "considered submitted"). C-294/11 Elsacom: the time limit is preclusive,
    so a late application is lost whatever the reason. -/
def RefundPeriod.submittedInTime (p : RefundPeriod) (submitted : Date) (complete : Bool) : Bool :=
  complete && decide (submitted.toDays ≤ p.deadline.toDays)

/-- Art. 16: a valid period has at most twelve months. -/
theorem RefundPeriod.months_le_twelve {p : RefundPeriod} (h : p.valid = true) : p.months ≤ 12 := by
  simp [RefundPeriod.valid, RefundPeriod.months] at h ⊢
  omega

/-- Art. 17: the minimum is never above EUR 400 and is EUR 50 exactly for periods ending the year. -/
theorem RefundPeriod.minAmount_spec (p : RefundPeriod) :
    p.minAmount ≤ 400 ∧ (p.minAmount = 50 ↔ p.endsYear = true) := by
  unfold RefundPeriod.minAmount
  cases p.endsYear <;> simp

/-- Art. 16: a period of less than three months is valid only as the remainder of the year. -/
theorem RefundPeriod.short_valid_endsYear {p : RefundPeriod} (h : p.valid = true)
    (hs : p.months < 3) : p.endsYear = true := by
  simp [RefundPeriod.valid] at h
  rcases h.2 with h | h
  · omega
  · simpa [RefundPeriod.endsYear] using h

/-- Art. 15(1): from the 2010 refund periods on, the deadline is 30 September of the next year. -/
theorem RefundPeriod.deadline_regular (p : RefundPeriod) (h : p.year ≠ 2009) :
    p.deadline = ⟨p.year + 1, 9, 30⟩ := by
  simp [RefundPeriod.deadline, h]

/-! ## Decision, payment and interest (Arts. 19 to 22, 26 and 27) -/

/-- The information requests made by the Member State of refund (Arts. 20 and 21). -/
inductive InfoRequests where
  /-- No request: Art. 19(2). -/
  | none
  /-- Additional information requested (Art. 20(1) first subparagraph); `reached` is when the
      request reached its addressee and `replied` when the answer reached the Member State of
      refund, if it did. -/
  | additional (reached : Date) (replied : Option Date)
  /-- Further additional information requested (Art. 20(1) second subparagraph). -/
  | further
  deriving DecidableEq, Repr

/-- Art. 20(2): the reply period is one month from the date the request reaches its addressee.
    A reply after that period is treated as no reply for Art. 21 (assumption). -/
def replyInTime (reached replied : Date) : Bool :=
  decide (replied.toDays ≤ (reached.addMonths 1).toDays)

/-- Arts. 19(2) and 21: the day number by which the decision must be notified, for an application
    received on `received` by the Member State of refund.
    * no request: four months from receipt (Art. 19(2));
    * additional information: two months from receipt of the information or, without a timely
      reply, from expiry of the one-month period of Art. 20(2), but at least six months from
      receipt (Art. 21 first paragraph);
    * further additional information: eight months from receipt (Art. 21 second paragraph). -/
def decisionDeadline (received : Date) : InfoRequests → Nat
  | .none => (received.addMonths 4).toDays
  | .additional reached replied =>
      let base := match replied with
        | some r => if replyInTime reached r then (r.addMonths 2).toDays
                    else ((reached.addMonths 1).addMonths 2).toDays
        | none => ((reached.addMonths 1).addMonths 2).toDays
      max base (received.addMonths 6).toDays
  | .further => (received.addMonths 8).toDays

/-- Art. 22(1): the refund is paid at the latest within 10 working days of the expiry of the
    decision deadline (working days of the Member State of refund, holidays `hol`). -/
def paymentDeadline (hol : List Date) (received : Date) (r : InfoRequests) : Nat :=
  addWorkingDays hol (decisionDeadline received r) 10

/-- Art. 21: when additional information is requested, the decision period is at least six months. -/
theorem decisionDeadline_additional_ge (received reached : Date) (replied : Option Date) :
    (received.addMonths 6).toDays ≤ decisionDeadline received (.additional reached replied) :=
  Nat.le_max_right _ _

/-- Arts. 19(2) and 21: asking for information never shortens the decision period below the four
    months of Art. 19(2). -/
theorem decisionDeadline_ge_four {received : Date} (hv : received.Valid) (r : InfoRequests) :
    (received.addMonths 4).toDays ≤ decisionDeadline received r := by
  cases r with
  | none => exact Nat.le_refl _
  | additional reached replied =>
    exact Nat.le_trans (addMonths_le_addMonths hv (by decide : 4 ≤ 6))
      (decisionDeadline_additional_ge received reached replied)
  | further => exact addMonths_le_addMonths hv (by decide : 4 ≤ 8)

/-- Art. 22(1): payment is due at least ten days after the decision deadline. -/
theorem decision_le_payment (hol : List Date) (received : Date) (r : InfoRequests) :
    decisionDeadline received r + 10 ≤ paymentDeadline hol received r :=
  le_addWorkingDays hol _ 10

/-- Art. 26: the facts that bear on interest. -/
structure LatePayment where
  /-- Day number of the last day for payment under Art. 22(1). -/
  lastPaymentDay : Nat
  /-- Day number on which the refund was actually paid. -/
  paidDay : Nat
  /-- Art. 26 second paragraph: day number on which the copies required under Art. 10 were
      received (0 if none were required). -/
  documentsReceivedDay : Nat := 0
  /-- Art. 26 second paragraph: the applicant did not submit requested information in time. -/
  informationLate : Bool := false
  deriving Repr

/-- Art. 27(1): interest runs from the day after the last day for payment until the day of
    payment, so for `paidDay - lastPaymentDay` days. Art. 26 second paragraph: none if requested
    information was late, and none until the Art. 10 copies were received. -/
def LatePayment.interestDays (l : LatePayment) : Nat :=
  if l.informationLate then 0 else l.paidDay - max l.lastPaymentDay l.documentsReceivedDay

/-- Art. 27(2): interest at the national annual rate for refunds to established taxable persons
    (or, failing that, the rate for late payment of VAT), given in basis points; computed on a
    365-day year, rounded down to the cent (assumption: national day-count rules vary). -/
def LatePayment.interestCents (l : LatePayment) (refundCents rateBp : Nat) : Nat :=
  refundCents * rateBp * l.interestDays / (10000 * 365)

/-- Art. 26: a refund paid by the deadline bears no interest. -/
theorem LatePayment.no_interest_if_on_time (l : LatePayment) (h : l.paidDay ≤ l.lastPaymentDay)
    (c r : Nat) : l.interestCents c r = 0 := by
  have : l.interestDays = 0 := by
    unfold LatePayment.interestDays
    split <;> omega
  simp [LatePayment.interestCents, this]

/-- Art. 26 second paragraph: late information excludes interest. -/
theorem LatePayment.no_interest_if_information_late (l : LatePayment)
    (h : l.informationLate = true) (c r : Nat) : l.interestCents c r = 0 := by
  simp [LatePayment.interestCents, LatePayment.interestDays, h]

/-- Art. 27(1): paying later never reduces the interest days. -/
theorem LatePayment.interestDays_mono (l : LatePayment) {p q : Nat} (h : p ≤ q) :
    ({ l with paidDay := p } : LatePayment).interestDays
      ≤ ({ l with paidDay := q } : LatePayment).interestDays := by
  unfold LatePayment.interestDays
  split <;> simp_all <;> omega

/-! ## Payment adjustments (Arts. 13, 22(2), 24(2), 25) -/

/-- Art. 22(2): paid in another Member State at the applicant's request, the bank charges for
    the transfer are deducted. -/
def amountPaid (approvedCents bankChargesCents : Nat) (paidInOtherMS : Bool) : Nat :=
  if paidInOtherMS then approvedCents - bankChargesCents else approvedCents

/-- Art. 24(2): the Member State of refund may suspend further refunds up to an unpaid
    administrative penalty or interest. Returns the amount still paid out. -/
def afterSuspension (refundCents unpaidPenaltyCents : Nat) : Nat :=
  refundCents - min refundCents unpaidPenaltyCents

/-- Art. 24(2): the suspension never exceeds the unpaid amount. -/
theorem afterSuspension_ge (r u : Nat) : r - u ≤ afterSuspension r u := by
  unfold afterSuspension; omega

/-- Arts. 13 and 25: a later adjustment of the deductible proportion (Art. 175 of Directive
    2006/112) increases or decreases the refund in the next application. -/
def correctedRefund (refundCents increaseCents decreaseCents : Nat) : Nat :=
  refundCents + increaseCents - decreaseCents

/-- Art. 23(2): what failure to decide in time means. -/
inductive SilenceRule where
  /-- National law treats silence as approval. -/
  | approval
  /-- National law treats silence as refusal. -/
  | refusal
  /-- National law gives established taxable persons another remedy, equally available. -/
  | nationalProcedures
  /-- No rule and no procedure. -/
  | nothing
  deriving DecidableEq, Repr

/-- Outcome of silence after the time limits. -/
inductive SilenceOutcome where
  | approved | refused | nationalRemedy | deemedRejected
  deriving DecidableEq, Repr

/-- Art. 23(2) second subparagraph: silence follows national law; with nothing available it is a
    deemed rejection, open to appeal under Art. 23(2) first subparagraph. -/
def silenceOutcome : SilenceRule → SilenceOutcome
  | .approval => .approved
  | .refusal => .refused
  | .nationalProcedures => .nationalRemedy
  | .nothing => .deemedRejected

/-! # Part II. Regulation (EU) No 904/2010: administrative cooperation -/

/-! ## Exchange on request (Arts. 6, 7 and 10) -/

/-- Art. 10: day number by which the requested authority must answer: three months from receipt
    of the request, one month if it already holds the information. Art. 6: a request forwarded
    to the central liaison office runs from that forwarding instead. Art. 11: other limits may be
    agreed; Art. 12: a delay must be explained. -/
def replyDeadline (received : Date) (forwardedToCLO : Option Date) (alreadyHeld : Bool) : Nat :=
  ((forwardedToCLO.getD received).addMonths (if alreadyHeld then 1 else 3)).toDays

/-- Art. 10 second paragraph: information already held must be given sooner. -/
theorem replyDeadline_held_le {d : Date} (hd : d.Valid) :
    replyDeadline d none true ≤ replyDeadline d none false := by
  show (d.addMonths 1).toDays ≤ (d.addMonths 3).toDays
  exact addMonths_le_addMonths hd (by decide : 1 ≤ 3)

/-- Grounds on which a request or an enquiry may be refused (Arts. 7(4) and 54). -/
inductive RefusalGround where
  /-- Art. 54(1)(a): disproportionate administrative burden. -/
  | disproportionateBurden
  /-- Art. 54(1)(b): the requesting authority has not exhausted its usual sources. -/
  | usualSourcesNotExhausted
  /-- Art. 54(2): national law does not allow such enquiries for its own purposes. -/
  | nationalLawBars
  /-- Art. 54(3): the requesting Member State could not give similar information (reciprocity). -/
  | noReciprocity
  /-- Art. 54(4): commercial, industrial or professional secret, or public policy. -/
  | secretOrPublicPolicy
  /-- Art. 7(4)(c): an enquiry on the same taxable person was made less than two years ago. -/
  | recentEnquiry (monthsAgo : Nat)
  /-- Art. 54(5): the information is held by a bank, financial institution, nominee or agent, or
      concerns ownership interests. -/
  | heldByBank
  deriving DecidableEq, Repr

/-- Arts. 7(4), 7(4a) and 54: whether a ground can justify refusing an enquiry into the amounts
    declared by a taxable person established in the requested Member State on supplies taxable in
    the requesting one. `commonRequest` is a common reasoned request of at least two Member States
    with indications of fraud (Art. 7(4a)), which only Art. 54(1)(b), (2), (3) and (4) can resist.
    Art. 54(5): bank secrecy is never a ground on its own. -/
def enquiryRefusable (commonRequest : Bool) : RefusalGround → Bool
  | .disproportionateBurden => !commonRequest
  | .usualSourcesNotExhausted => true
  | .nationalLawBars => true
  | .noReciprocity => true
  | .secretOrPublicPolicy => true
  | .recentEnquiry m => !commonRequest && decide (m < 24)
  | .heldByBank => false

/-- Art. 7(4a): a common request removes grounds, it never adds one. -/
theorem enquiryRefusable_common_le (g : RefusalGround) (h : enquiryRefusable true g = true) :
    enquiryRefusable false g = true := by
  cases g <;> simp_all [enquiryRefusable]

/-- Art. 54(5): bank secrecy alone never justifies a refusal. -/
theorem not_refusable_bank (c : Bool) : enquiryRefusable c .heldByBank = false := rfl

/-- Art. 7(4) second subparagraph point (c): an enquiry two years or more after the previous one
    cannot be refused on that ground. -/
theorem recentEnquiry_two_years (c : Bool) (m : Nat) (h : 24 ≤ m) :
    enquiryRefusable c (.recentEnquiry m) = false := by
  cases c <;> simp [enquiryRefusable] <;> omega

/-- Art. 7(4) third subparagraph: after refusing on Art. 54(1) or (2) to (4) grounds, the
    requested authority must still give the dates and values of the relevant supplies over the
    previous two years. -/
def mustStillGiveSupplyData : RefusalGround → Bool
  | .disproportionateBurden | .usualSourcesNotExhausted | .nationalLawBars | .noReciprocity
  | .secretOrPublicPolicy => true
  | _ => false

/-! ## Other time limits of the Regulation -/

/-- Time limits of Regulation 904/2010 (as in force on 10 December 2026). -/
inductive Limit904 where
  /-- Art. 22(1): checks of identification data at the latest six months after identification. -/
  | identificationChecks
  /-- Art. 30(2): answer to a proposal for a simultaneous control: two weeks in principle, one
      month at the latest. -/
  | simultaneousControlAnswer
  /-- Art. 51(2): acknowledgement of a request not lodged electronically: five working days. -/
  | acknowledgement
  /-- Art. 48(1): forwarding of a refund application under Directive 2008/9: 15 calendar days. -/
  | refundForwarding
  /-- Arts. 37a and 37b: SME cross-border exemption data: 15 working days. -/
  | smeExchange
  /-- Arts. 46(1), 47b(2): identification data of OSS users: 10 days after the end of the month. -/
  | ossIdentification
  /-- Art. 46(2), 46(3): OSS return data and payments: 10 days after the end of the month. -/
  | ossReturnAndPayment
  /-- Arts. 47e(2) and 47f: IOSS return data and payments: 20 days after the end of the month. -/
  | iossReturnAndPayment
  /-- Art. 47i(5): records not received within 30 days of the request. -/
  | recordsRequest
  deriving DecidableEq, Repr

/-- A time limit as a number and a unit. -/
inductive LimitValue where
  | calendarDays (n : Nat)
  | workingDays (n : Nat)
  | months (n : Nat)
  | daysAfterMonthEnd (n : Nat)
  deriving DecidableEq, Repr

/-- The outer value of each time limit. -/
def Limit904.value : Limit904 → LimitValue
  | .identificationChecks => .months 6
  | .simultaneousControlAnswer => .months 1
  | .acknowledgement => .workingDays 5
  | .refundForwarding => .calendarDays 15
  | .smeExchange => .workingDays 15
  | .ossIdentification => .daysAfterMonthEnd 10
  | .ossReturnAndPayment => .daysAfterMonthEnd 10
  | .iossReturnAndPayment => .daysAfterMonthEnd 20
  | .recordsRequest => .calendarDays 30

/-- The expiry day number of a time limit running from `event` (holidays `hol` for working days;
    "after the end of the month" counts from the last day of the month of `event`). -/
def Limit904.expiry (hol : List Date) (l : Limit904) (event : Date) : Nat :=
  match l.value with
  | .calendarDays n => event.toDays + n
  | .workingDays n => addWorkingDays hol event.toDays n
  | .months n => (event.addMonths n).toDays
  | .daysAfterMonthEnd n => (lastDayOfMonthAfter event 0).toDays + n

/-- Art. 48(1) and Directive 2008/9: the refund application reaches the Member State of refund
    within 15 days of its receipt in the Member State of establishment. -/
def refundForwardingDeadline (receivedInEstablishmentMS : Date) : Nat :=
  Limit904.refundForwarding.expiry [] receivedInEstablishmentMS

/-- Art. 55(5) last sentence: Art. 17 information is stored at most ten years. Art. 18: it is
    available at least five years from the end of the first calendar year of access. -/
def storageMaxYears : Nat := 10
/-- See `storageMaxYears`. -/
def availabilityMinYears : Nat := 5

/-- Art. 23(a): a person may be presumed to have ceased its activity if, though required to,
    it filed no VAT returns and recapitulative statements for a year after the deadline for the
    first missing one: the VAT number is then shown as invalid. -/
def presumedCeased (firstMissedDeadline today : Date) (filedSince : Bool) : Bool :=
  !filedSince && decide ((firstMissedDeadline.addMonths 12).toDays ≤ today.toDays)

/-! ## CESOP (Directive 2006/112 Arts. 243a to 243d; Reg 904/2010 Arts. 24a to 24f) -/

/-- Directive 2006/112 Art. 243b(2): the record-keeping threshold: more than 25 cross-border
    payments to the same payee in a calendar quarter. -/
def cesopThreshold : Nat := 25

/-- Date from which payment service providers keep records (Directive (EU) 2020/284, Art. 2). -/
def cesopStart : Date := ⟨2024, 1, 1⟩

/-- One payee as seen by a payment service provider in one quarter and one Member State. -/
structure PayeeQuarter where
  /-- Art. 243b(1): cross-border payments (payer in a Member State, payee located in another
      Member State, a third territory or a third country, by IBAN or BIC under Art. 243c). -/
  crossBorderPayments : Nat
  /-- Art. 243b(3): of those, payments where at least one payment service provider of the payee
      is located in a Member State (by its BIC): the payer's provider does not keep records of
      them, but counts them. -/
  payeePspInEU : Nat := 0
  deriving Repr

/-- Art. 243b(2): the payee is above the threshold (counted per Member State and identifier, or
    per payee where several identifiers are known). -/
def PayeeQuarter.aboveThreshold (p : PayeeQuarter) : Bool := decide (cesopThreshold < p.crossBorderPayments)

/-- Art. 243b(1) to (3): number of payments the payer's payment service provider must record. -/
def PayeeQuarter.recordedByPayerPsp (p : PayeeQuarter) : Nat :=
  if p.aboveThreshold then p.crossBorderPayments - p.payeePspInEU else 0

/-- Art. 243b(2): 25 payments do not trigger the obligation, 26 do. -/
theorem cesop_threshold_exact :
    ({ crossBorderPayments := 25 } : PayeeQuarter).aboveThreshold = false ∧
    ({ crossBorderPayments := 26 } : PayeeQuarter).aboveThreshold = true := ⟨rfl, rfl⟩

/-- Art. 243b(3): payments whose payee uses an EU provider still count towards the threshold:
    the threshold depends only on the total. -/
theorem cesop_count_includes_eu (n a b : Nat) :
    ({ crossBorderPayments := n, payeePspInEU := a } : PayeeQuarter).aboveThreshold
      = ({ crossBorderPayments := n, payeePspInEU := b } : PayeeQuarter).aboveThreshold := rfl

/-- Art. 243b(4)(a): records are kept for three calendar years from the end of the calendar year
    of the payment: until 31 December of year + 3. -/
def cesopRecordsUntil (payment : Date) : Date := ⟨payment.year + 3, 12, 31⟩

/-- Reg 904/2010 Art. 24b(1)(a): the payment service provider reports by the end of the month
    following the quarter. -/
def pspReportDeadline (inQuarter : Date) : Date := lastDayOfMonthAfter (quarterLastMonth inQuarter) 1

/-- Reg 904/2010 Art. 24b(3): the Member State transmits to CESOP by the tenth day of the second
    month following the quarter. -/
def cesopTransmissionDeadline (inQuarter : Date) : Date := dayOfMonthAfter (quarterLastMonth inQuarter) 2 10

/-- Reg 904/2010 Art. 24c(2): CESOP keeps the data at most five years from the end of the year of
    transmission. -/
def cesopRetentionUntil (transmitted : Date) : Date := ⟨transmitted.year + 5, 12, 31⟩

/-- Who may access CESOP and VIES data. -/
inductive Accessor where
  | eurofiscLiaisonOfficial
  | eppo
  | olaf
  | otherOfficial
  deriving DecidableEq, Repr

/-- Data sets for access purposes. -/
inductive DataSet where
  /-- Art. 17(1)(a) to (c): VIES identification and recapitulative statement data (until the
      central VIES replaces them). -/
  | viesNational
  /-- Art. 17(1)(e) and (f): import and OSS data. -/
  | importAndOss
  /-- Art. 24b(3): CESOP payment data. -/
  | cesop
  /-- Art. 24g(2): central VIES (from 1 July 2030, Reg 2025/517). -/
  | centralVies
  deriving DecidableEq, Repr

/-- Reg 2026/1743, applicable from 17 August 2027. -/
def eppoOlafStart : Date := ⟨2027, 8, 17⟩
/-- Last day of EPPO and OLAF access to national VIES data (Arts. 49a(1)(a), 49b(1)(a)). -/
def viesNationalEnd : Date := ⟨2032, 6, 30⟩
/-- Central VIES, from 1 July 2030 (Arts. 49a(1)(d), 49b(1)(d)). -/
def centralViesStart : Date := ⟨2030, 7, 1⟩

/-- Reg 904/2010 Art. 24d as amended by Reg 2026/1743, and Arts. 49a and 49b: centralised access
    on day `d`, for a purpose the provision allows (`purposeOk`: fraud investigation or detection
    for Eurofisc, Art. 22 EPPO Regulation competence for the EPPO, customs-related investigations
    for OLAF). Eurofisc liaison officials' access to the other data sets follows other articles
    and is not modelled here (returns `false` for them). -/
def hasAccess (who : Accessor) (ds : DataSet) (d : Date) (purposeOk : Bool) : Bool :=
  purposeOk &&
  match who, ds with
  | .eurofiscLiaisonOfficial, .cesop => decide (cesopStart.toDays ≤ d.toDays)
  | .eppo, ds | .olaf, ds =>
      decide (eppoOlafStart.toDays ≤ d.toDays) &&
      match ds with
      | .viesNational => decide (d.toDays ≤ viesNationalEnd.toDays)
      | .importAndOss | .cesop => true
      | .centralVies => decide (centralViesStart.toDays ≤ d.toDays)
  | _, _ => false

/-- On 10 December 2026, before Reg 2026/1743 applies, neither the EPPO nor OLAF has access. -/
theorem no_eppo_olaf_access_2026 (ds : DataSet) (p : Bool) :
    hasAccess .eppo ds ⟨2026, 12, 10⟩ p = false ∧ hasAccess .olaf ds ⟨2026, 12, 10⟩ p = false := by
  cases ds <;> cases p <;> decide

/-- Art. 24d: no access without a fraud-related purpose. -/
theorem no_access_without_purpose (w : Accessor) (ds : DataSet) (d : Date) :
    hasAccess w ds d false = false := rfl

/-! ## Eurofisc (Arts. 33 to 37) -/

/-- Art. 34(1): each Member State chooses its Eurofisc working fields and may leave them;
    Art. 36(1): it designates at least one liaison official. -/
structure EurofiscMembership where
  liaisonOfficials : Nat
  workingFields : List String
  deriving Repr

/-- Art. 36(1): the designation requirement. -/
def EurofiscMembership.compliant (m : EurofiscMembership) : Bool := decide (1 ≤ m.liaisonOfficials)

/-! # Part III. Implementing Regulation (EU) No 282/2011 -/

/-! ## Place of establishment and fixed establishment (Arts. 10, 11, 13a, 53) -/

/-- Art. 10(2): the facts used to find where a business is established. -/
structure BusinessSeat where
  /-- Where essential decisions on general management are taken. -/
  decisions : MemberState
  /-- Where the registered office is. -/
  registeredOffice : MemberState
  /-- Where management meets. -/
  managementMeets : MemberState
  deriving DecidableEq, Repr

/-- Art. 10(1) and (2): the place of central administration. If the three criteria agree, that
    place; if not, the decisions criterion prevails. A mere postal address is not among the
    inputs (Art. 10(3)). -/
def BusinessSeat.place (b : BusinessSeat) : MemberState := b.decisions

/-- Art. 10(2) second subparagraph: a registered office elsewhere does not move the place of
    establishment. -/
theorem BusinessSeat.registered_irrelevant (b : BusinessSeat) (m : MemberState) :
    ({ b with registeredOffice := m } : BusinessSeat).place = b.place := rfl

/-- An establishment other than the seat (Arts. 11, 13a(b), 53). -/
structure Establishment where
  /-- Sufficient degree of permanence. -/
  permanent : Bool
  /-- Suitable human resources (C-605/12 Welmory: its own or permanently at its disposal; the
      resources of a related company providing services to it do not count, C-333/20). -/
  humanResources : Bool
  /-- Suitable technical resources. -/
  technicalResources : Bool
  /-- The structure allows it to receive and use services for its own needs (Art. 11(1)). -/
  canReceiveAndUse : Bool
  /-- The structure allows it to provide the services it supplies (Art. 11(2)). -/
  canProvide : Bool
  /-- It holds a VAT identification number (irrelevant on its own, Art. 11(3)). -/
  hasVatNumber : Bool := false
  /-- It is a separate legal person, e.g. a subsidiary (irrelevant on its own, C-547/18). -/
  separateEntity : Bool := false
  deriving Repr

/-- Structure common to Art. 11(1) and (2). -/
def Establishment.structure (e : Establishment) : Bool :=
  e.permanent && e.humanResources && e.technicalResources

/-- Art. 11(1): fixed establishment as a customer (Art. 44 of Directive 2006/112). -/
def Establishment.fixedAsCustomer (e : Establishment) : Bool := e.structure && e.canReceiveAndUse

/-- Art. 11(2): fixed establishment as a supplier (Arts. 45, 56(2), 192a). -/
def Establishment.fixedAsSupplier (e : Establishment) : Bool := e.structure && e.canProvide

/-- Art. 11(3): a VAT identification number does not make a fixed establishment. -/
theorem Establishment.vat_number_irrelevant (e : Establishment) (b : Bool) :
    ({ e with hasVatNumber := b } : Establishment).fixedAsCustomer = e.fixedAsCustomer ∧
    ({ e with hasVatNumber := b } : Establishment).fixedAsSupplier = e.fixedAsSupplier :=
  ⟨rfl, rfl⟩

/-- Art. 11: without human resources there is no fixed establishment in either sense. -/
theorem Establishment.needs_staff (e : Establishment) (h : e.humanResources = false) :
    e.fixedAsCustomer = false ∧ e.fixedAsSupplier = false := by
  simp [Establishment.fixedAsCustomer, Establishment.fixedAsSupplier, Establishment.structure, h]

/-- Art. 53(2): whether a fixed establishment in the Member State where VAT is due intervenes in
    a supply (Art. 192a(b) of Directive 2006/112). Resources used only for administrative support
    (accounting, invoicing, debt collection) do not count; an invoice under that establishment's
    VAT number makes it intervene unless proven otherwise. -/
def intervenes (fe : Establishment) (resourcesUsedForSupply onlyAdminSupport invoicedUnderItsNumber
    proofToContrary : Bool) : Bool :=
  fe.fixedAsSupplier &&
    ((resourcesUsedForSupply && !onlyAdminSupport) || (invoicedUnderItsNumber && !proofToContrary))

/-! ## Status, capacity and location of the customer (Arts. 17 to 24) -/

/-- The kind of service, for Art. 18(2) second subparagraph. -/
inductive ServiceClass where
  /-- Telecommunications, broadcasting, electronically supplied services, or (from ViDA)
      virtual events under Art. 54(1) second subparagraph. -/
  | tbeOrVirtual
  | otherService
  deriving DecidableEq, Repr

/-- What the supplier knows about a customer established in the Union. -/
structure CustomerInfo where
  /-- Art. 18(1)(a): communicated a VAT number confirmed through VIES (Reg 904/2010 Art. 31). -/
  validatedVatNumber : Bool := false
  /-- Art. 18(1)(b): has applied for a number and the supplier has other proof, verified by
      normal commercial security measures. -/
  appliedWithProof : Bool := false
  /-- Art. 18(2) first subparagraph: the supplier can show the customer gave no VAT number. -/
  noVatNumberShown : Bool := true
  /-- The supplier has information to the contrary. -/
  infoToContrary : Bool := false
  /-- Art. 19 first subparagraph: the service is exclusively for private use (including staff). -/
  exclusivelyPrivate : Bool := false
  deriving Repr

/-- Customer status as determined by the supplier. -/
inductive Status where
  | taxable
  | nonTaxable
  /-- The presumptions of Art. 18 do not settle the question. -/
  | undetermined
  deriving DecidableEq, Repr

/-- Arts. 18(1), 18(2) and 19: the status the supplier may rely on.
    * Art. 18(2) second subparagraph (as amended by 2025/518): for TBE services and virtual events,
      a customer who has not communicated a VAT number may be treated as non-taxable
      "irrespective of information to the contrary";
    * Art. 18(1): a validated VAT number, or an application with proof, gives taxable status,
      unless information to the contrary;
    * Art. 18(2) first subparagraph: shown absence of a number gives non-taxable status, unless
      information to the contrary;
    * Art. 19: exclusively private use makes the customer non-taxable; mixed use stays under
      Art. 44 (taxable) unless abusive. -/
def customerStatus (k : ServiceClass) (c : CustomerInfo) : Status :=
  if c.exclusivelyPrivate then .nonTaxable
  else if k = .tbeOrVirtual ∧ !c.validatedVatNumber ∧ !c.appliedWithProof ∧ c.noVatNumberShown then
    .nonTaxable
  else if c.infoToContrary then .undetermined
  else if c.validatedVatNumber || c.appliedWithProof then .taxable
  else if c.noVatNumberShown then .nonTaxable
  else .undetermined

/-- Art. 18(2) second subparagraph: for TBE services, information to the contrary cannot turn a
    customer without VAT number into a taxable one. -/
theorem customerStatus_tbe_no_number (c : CustomerInfo) (h1 : c.validatedVatNumber = false)
    (h2 : c.appliedWithProof = false) (h3 : c.noVatNumberShown = true) :
    customerStatus .tbeOrVirtual c = .nonTaxable := by
  unfold customerStatus
  split <;> simp_all

/-- Art. 18(1)(a): a validated VAT number makes the customer taxable, absent information to the
    contrary and private use, whatever the service. -/
theorem customerStatus_validated (k : ServiceClass) (c : CustomerInfo)
    (h1 : c.validatedVatNumber = true) (h2 : c.infoToContrary = false)
    (h3 : c.exclusivelyPrivate = false) : customerStatus k c = .taxable := by
  unfold customerStatus
  simp [h1, h2, h3]

/-- Art. 19 first subparagraph: private use always means non-taxable. -/
theorem customerStatus_private (k : ServiceClass) (c : CustomerInfo)
    (h : c.exclusivelyPrivate = true) : customerStatus k c = .nonTaxable := by
  simp [customerStatus, h]

/-- Art. 21: a taxable customer established in several countries: the country of the fixed
    establishment receiving and using the service, if any, else the business seat (Art. 22(1)
    third subparagraph: if the receiving establishment cannot be identified, the seat). -/
def b2bLocation (seat : MemberState) (receivingFixedEstablishment : Option MemberState) :
    MemberState :=
  receivingFixedEstablishment.getD seat

/-- Art. 24: a non-taxable customer in several countries. -/
inductive NonTaxableCustomer where
  /-- A legal person: Art. 13a(a) central administration and (b) another establishment;
      `usedAtOther` is evidence that the service is used at the other one. -/
  | legal (centralAdmin other : MemberState) (usedAtOther : Bool)
  /-- A natural person: usual residence, permanent address, evidence of use at the address. -/
  | natural (usualResidence permanentAddress : MemberState) (usedAtAddress : Bool)
  deriving DecidableEq, Repr

/-- Art. 24: priority to the central administration, resp. to the usual residence, unless there
    is evidence of use at the other place. -/
def NonTaxableCustomer.location : NonTaxableCustomer → MemberState
  | .legal ca o u => if u then o else ca
  | .natural r a u => if u then a else r

/-- From the status and location to the customer of `EuLaw.Tax.VAT.placeOfService`. -/
def toCustomer (s : Status) (location : MemberState) : Option Customer :=
  match s with
  | .taxable => some (.taxable location)
  | .nonTaxable => some (.nonTaxable location)
  | .undetermined => none

/-! ## Presumptions for the location of the customer (Arts. 24a, 24b, 24d, 24f) -/

/-- Art. 24f: items of evidence. -/
inductive EvidenceKind where
  | billingAddress | ipAddress | bankDetails | mobileCountryCode | landline | other
  deriving DecidableEq, Repr

/-- One item of evidence pointing to a Member State. -/
structure Evidence where
  kind : EvidenceKind
  country : MemberState
  /-- Art. 24b second paragraph: provided by a person involved in the supply other than the
      supplier or the customer (e.g. a payment provider). -/
  fromThirdParty : Bool := false
  deriving DecidableEq, Repr

/-- Number of distinct kinds of evidence pointing to `m`, among those allowed by `ok`. -/
def itemsFor (ok : Evidence → Bool) (ev : List Evidence) (m : MemberState) : Nat :=
  ((ev.filter (fun e => ok e && e.country == m)).map (·.kind)).eraseDups.length

/-- Art. 24b second paragraph: EUR 100 000 threshold of the simplified one-item rule. -/
def oneItemThreshold : Nat := 100000

/-- How the TBE service reaches a non-taxable customer (Arts. 24a, 24b). -/
inductive Channel where
  /-- Art. 24a(1): at a place where physical presence is needed (phone box, wi-fi hot spot,
      internet café, restaurant, hotel lobby). -/
  | physicalLocation (m : MemberState)
  /-- Art. 24a(2): on board a ship, aircraft or train within the Union: country of departure. -/
  | onBoard (departure : MemberState)
  /-- Art. 24b(a): fixed land line, place of installation. -/
  | landline (m : MemberState)
  /-- Art. 24b(b): mobile network, country of the SIM's mobile country code. -/
  | mobile (mcc : MemberState)
  /-- Art. 24b(c): decoder or viewing card, place of the decoder or where the card is sent. -/
  | decoder (m : MemberState)
  /-- Art. 24b(d): other circumstances. -/
  | otherChannel
  deriving DecidableEq, Repr

/-- The supplier's data relevant to Art. 24b second paragraph. -/
structure TbeSupplier where
  /-- Total value excl. VAT of point (d) supplies from its establishment in the current year. -/
  currentYear : Nat := 0
  /-- The same for the preceding calendar year. -/
  previousYear : Nat := 0
  deriving Repr

/-- Art. 24b second and third paragraphs: the one-item rule applies while neither year exceeds
    EUR 100 000 ("does not exceed"; once exceeded, as of that time). -/
def TbeSupplier.small (s : TbeSupplier) : Bool :=
  decide (s.currentYear ≤ oneItemThreshold) && decide (s.previousYear ≤ oneItemThreshold)

/-- Art. 24b(d): the first Member State (in `MemberState.all` order) supported by enough
    non-contradictory evidence: two distinct items, or for a small supplier one item from points
    (a) to (e) of Art. 24f given by a third party. -/
def evidencePresumption (s : TbeSupplier) (ev : List Evidence) : Option MemberState :=
  MemberState.all.find? fun m =>
    decide (2 ≤ itemsFor (fun _ => true) ev m) ||
      (s.small && decide (1 ≤ itemsFor (fun e => e.fromThirdParty && e.kind != .other) ev m))

/-- Arts. 24a and 24b: the presumed location of the non-taxable customer of a TBE service, if
    the presumption applies. -/
def presumedLocation (s : TbeSupplier) (ch : Channel) (ev : List Evidence) : Option MemberState :=
  match ch with
  | .physicalLocation m | .onBoard m | .landline m | .mobile m | .decoder m => some m
  | .otherChannel => evidencePresumption s ev

/-- Art. 24d(1): the supplier rebuts an Art. 24a or 24b(a) to (c) presumption with three items of
    non-contradictory evidence pointing elsewhere. Art. 24b(d) is not rebuttable by the supplier
    (it is the supplier's own identification). -/
def rebutted (ch : Channel) (ev : List Evidence) : Option MemberState :=
  match ch with
  | .otherChannel => none
  | _ => MemberState.all.find? fun m => decide (3 ≤ itemsFor (fun _ => true) ev m)

/-- The place of the customer for Art. 58 of Directive 2006/112: the rebuttal if any, else the
    presumption. Art. 24d(2): the tax authority may rebut for misuse (not modelled). -/
def customerLocation (s : TbeSupplier) (ch : Channel) (ev : List Evidence) : Option MemberState :=
  match rebutted ch ev with
  | some m => some m
  | none => presumedLocation s ch ev

/-- Art. 24a, 24b(a) to (c): channel presumptions always give a place. -/
theorem presumedLocation_channel (s : TbeSupplier) (ev : List Evidence) (m : MemberState) :
    presumedLocation s (.mobile m) ev = some m ∧ presumedLocation s (.landline m) ev = some m :=
  ⟨rfl, rfl⟩

/-- Art. 24b(d): with no evidence there is no presumption. -/
theorem evidencePresumption_nil (s : TbeSupplier) : evidencePresumption s [] = none := by
  unfold evidencePresumption
  cases s.small <;> decide

/-! ## Electronically supplied services (Art. 7, Annex I) and platforms (Arts. 5b, 5d, 9a) -/

/-- Services named in Art. 7(2) and (3) and Annex I. -/
inductive DigitalService where
  -- Art. 7(2) and Annex I
  | softwareDownload | websiteHosting | automatedService | onlineMarketplaceAccess | ispPackage
  | streamingMusicOrFilm | onlineGames | eBook | onlineNewspaper | distanceTeachingAutomated
  | onlineAuctionAutomated | digitalImages
  -- Art. 7(3)
  | broadcasting | telecommunications | goodsOrderedOnline | tangibleMedia | printedMatter
  | professionalAdviceByEmail | teacherLiveOnline | offlineRepair | advertisingInPrint
  | telephoneHelpdesk | correspondenceCourse | conventionalAuction | eventTicketsOnline
  | accommodationOrTransportBookedOnline
  deriving DecidableEq, Repr

/-- Art. 7(1) to (3): the service is an "electronically supplied service" (essentially automated,
    minimal human intervention, impossible without IT). -/
def DigitalService.electronicallySupplied : DigitalService → Bool
  | .softwareDownload | .websiteHosting | .automatedService | .onlineMarketplaceAccess
  | .ispPackage | .streamingMusicOrFilm | .onlineGames | .eBook | .onlineNewspaper
  | .distanceTeachingAutomated | .onlineAuctionAutomated | .digitalImages => true
  | _ => false

/-- Art. 7(3)(t) and (u): event tickets and bookings made online are not electronically
    supplied services; Art. 7(3)(j): live teaching over the internet is not either. -/
theorem online_bookings_not_ess :
    DigitalService.eventTicketsOnline.electronicallySupplied = false ∧
    DigitalService.accommodationOrTransportBookedOnline.electronicallySupplied = false ∧
    DigitalService.teacherLiveOnline.electronicallySupplied = false := ⟨rfl, rfl, rfl⟩

/-- An electronic interface's role in a supply of goods (Art. 5b) or of electronic services
    (Art. 9a). -/
structure InterfaceRole where
  setsTerms : Bool := false
  authorisesCharge : Bool := false
  involvedInOrderingOrDelivery : Bool := false
  /-- Art. 5b third paragraph and Art. 9a(3): only payment processing. -/
  onlyPayments : Bool := false
  /-- Art. 5b third paragraph (b), (c): only listing or advertising, or only redirecting. -/
  onlyListingOrRedirecting : Bool := false
  /-- Art. 9a(1) second subparagraph: invoice and bill identify the provider as supplier, as
      reflected in the contracts. -/
  providerExplicitlyIndicated : Bool := false
  deriving Repr

/-- Art. 5b: the interface "facilitates" a supply of goods, so Art. 14a of Directive 2006/112 can
    make it the deemed supplier. -/
def InterfaceRole.facilitatesGoods (r : InterfaceRole) : Bool :=
  !r.onlyPayments && !r.onlyListingOrRedirecting &&
    (r.setsTerms || r.authorisesCharge || r.involvedInOrderingOrDelivery)

/-- Art. 9a(1) and (3): the interface taking part in a supply of electronic services is presumed
    to act in its own name (so it is the supplier, Art. 28 of Directive 2006/112). It can rebut
    only by explicitly indicating the provider, which is not allowed if it authorises the charge,
    authorises delivery or sets the general terms. -/
def InterfaceRole.presumedSupplierEss (r : InterfaceRole) : Bool :=
  !r.onlyPayments &&
    (!r.providerExplicitlyIndicated || r.authorisesCharge || r.setsTerms
      || r.involvedInOrderingOrDelivery)

/-- Art. 9a(1) third subparagraph: an app store that authorises the charge is the supplier,
    whatever its invoices say. -/
theorem presumedSupplierEss_charge (r : InterfaceRole) (h1 : r.onlyPayments = false)
    (h2 : r.authorisesCharge = true) : r.presumedSupplierEss = true := by
  simp [InterfaceRole.presumedSupplierEss, h1, h2]

/-- Art. 5b third paragraph: a pure payment processor never facilitates. -/
theorem facilitatesGoods_payments (r : InterfaceRole) (h : r.onlyPayments = true) :
    r.facilitatesGoods = false := by
  simp [InterfaceRole.facilitatesGoods, h]

/-! ## Proof of intra-Community transport (Art. 45a) -/

/-- Art. 45a(3): kinds of evidence of dispatch or transport. -/
inductive TransportEvidence where
  /-- Point (a): CMR, bill of lading, airfreight invoice, carrier's invoice. -/
  | transportDocument
  /-- Point (b): insurance policy or bank payment for transport, notarial or other official
      document, warehouse keeper's receipt in the destination Member State. -/
  | otherDocument
  deriving DecidableEq, Repr

/-- An item of evidence and whether it was issued by a party independent of the vendor, of the
    acquirer and of the issuers of the other items. -/
structure TransportItem where
  kind : TransportEvidence
  independent : Bool
  deriving DecidableEq, Repr

/-- Art. 45a(1)(a) and (b)(ii): two independent non-contradictory items, of which at least one is
    a transport document (two of point (a), or one of (a) and one of (b)). -/
def twoItemsRule (items : List TransportItem) : Bool :=
  let ind := items.filter (·.independent)
  let a := (ind.filter (·.kind == .transportDocument)).length
  let b := (ind.filter (·.kind == .otherDocument)).length
  decide (2 ≤ a) || (decide (1 ≤ a) && decide (1 ≤ b))

/-- Art. 45a(1): the presumption that goods left the Member State of departure for another Member
    State. `byAcquirer`: transport by or for the acquirer, which needs its written statement,
    furnished by the tenth day of the month following the supply. -/
def transportPresumed (byAcquirer : Bool) (supply : Date) (statementReceived : Option Date)
    (items : List TransportItem) : Bool :=
  twoItemsRule items &&
    (!byAcquirer ||
      match statementReceived with
      | some s => decide (s.toDays ≤ (dayOfMonthAfter supply 1 10).toDays)
      | none => false)

/-- Art. 45a(3): two "other" documents are never enough without a transport document. -/
theorem twoItemsRule_needs_transport_document :
    twoItemsRule [⟨.otherDocument, true⟩, ⟨.otherDocument, true⟩] = false := rfl

/-! ## Special schemes: OSS and IOSS (Arts. 57a to 63c) -/

/-- The special schemes of Title XII, Chapter 6 of Directive 2006/112 (Art. 57a). From 1 July 2028
    (Reg 2025/518) a transfer-of-own-goods scheme is added; not modelled. -/
inductive Scheme where
  | nonUnion
  | union
  | importScheme
  deriving DecidableEq, Repr

/-- The return period of a scheme: a calendar quarter for the non-Union and Union schemes
    (Arts. 364, 369f), a month for the import scheme (Art. 369s). -/
def Scheme.monthly : Scheme → Bool
  | .importScheme => true
  | _ => false

/-- First day of the return period following the one containing `d`. -/
def Scheme.nextPeriodStart (s : Scheme) (d : Date) : Date :=
  if s.monthly then nextMonthStart d else nextQuarterStart d

/-- Directive 2006/112 Arts. 364, 369f, 369s: the return is due by the end of the month following
    the return period containing `d`. -/
def Scheme.returnDue (s : Scheme) (d : Date) : Date :=
  if s.monthly then lastDayOfMonthAfter d 1 else lastDayOfMonthAfter (quarterLastMonth d) 1

/-- Art. 57d(1): the non-Union or Union scheme applies from the first day of the quarter after the
    notification, or from the first supply if it came earlier and the taxable person notified by
    the tenth day of the month after it. Art. 57d(2): the import scheme applies from the day the
    IOSS number is allocated (`allocated`). -/
def schemeStart (s : Scheme) (notified : Date) (firstSupply : Option Date) (allocated : Date) :
    Date :=
  match s with
  | .importScheme => allocated
  | _ =>
    match firstSupply with
    | some f =>
        if f.toDays < (nextQuarterStart notified).toDays ∧
            notified.toDays ≤ (dayOfMonthAfter f 1 10).toDays then f
        else nextQuarterStart notified
    | none => nextQuarterStart notified

/-- Art. 57g: voluntary cessation. Notice at least 15 days before the end of the quarter (month for
    the import scheme) preceding the one of cessation; effective on the first day of the next
    quarter (month). A later notice moves cessation one period further. -/
def cessationEffective (s : Scheme) (notice : Date) : Date :=
  let periodEnd := if s.monthly then lastDayOfMonthAfter notice 0 else quarterEnd notice
  let next := s.nextPeriodStart notice
  if notice.toDays + 15 ≤ periodEnd.toDays then next else s.nextPeriodStart next

/-- Reasons for exclusion (Art. 58; Directive 2006/112 Arts. 363, 369e, 369r). -/
inductive ExclusionReason where
  /-- Change of place of business or fixed establishment, or of the place of dispatch, on the
      given date. -/
  | changeOfEstablishment (on : Date)
  /-- Persistent failure to comply (Art. 58b(2)). -/
  | persistentFailure
  /-- Other grounds (cessation, conditions no longer met). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 58(2) and (3): date from which an exclusion takes effect, the decision having been sent
    electronically on `sent`. -/
def exclusionEffective (s : Scheme) (r : ExclusionReason) (sent : Date) : Date :=
  match r with
  | .changeOfEstablishment on => on
  | .persistentFailure => if s.monthly then sent.addDays 1 else s.nextPeriodStart sent
  | .other => s.nextPeriodStart sent

/-- Art. 58(4): after exclusion from the import scheme (other than for persistent failure) the
    IOSS number stays valid for imports of goods supplied before, for at most two months. -/
def iossNumberValidUntil (r : ExclusionReason) (effective : Date) : Option Date :=
  match r with
  | .persistentFailure => none
  | _ => some (effective.addMonths 2)

/-- Art. 58b(1): after exclusion for persistent failure, no special scheme in any Member State
    for two years following the return period of exclusion: the first day on which a scheme may
    be used again. Assumption: the return period "during which" the person was excluded is the
    one in which the decision was sent. Not for the import scheme when the failure was the
    intermediary's (`intermediaryFault`). -/
def quarantineEnds (s : Scheme) (sent : Date) (intermediaryFault : Bool) : Option Date :=
  if s = .importScheme ∧ intermediaryFault then none
  else some ((s.nextPeriodStart sent).addMonths 24)

/-- Art. 58b(1) third subparagraph: a deleted intermediary may act again two years after the month
    of deletion. -/
def intermediaryBanUntil (deleted : Date) : Date := (nextMonthStart deleted).addMonths 24

/-- One return period, for Art. 58b(2). -/
structure PeriodRecord where
  /-- An Art. 60a return reminder was issued. -/
  returnReminded : Bool := false
  /-- The return was filed within 10 days of that reminder. -/
  filedWithin10 : Bool := true
  /-- An Art. 63a payment reminder was issued. -/
  paymentReminded : Bool := false
  /-- Amount still unpaid 10 days after the payment reminder, in cents. -/
  unpaidAfter10Cents : Nat := 0
  /-- Art. 58b(2)(c): records not made available one month after a reminder. -/
  recordsWithheld : Bool := false
  deriving Repr

/-- Art. 58b(2)(b): EUR 100, in cents. -/
def unpaidFloorCents : Nat := 10000

/-- Art. 58b(2): persistent failure, judged on the three immediately preceding return periods
    (`last3`):
    (a) returns reminded and not filed within 10 days for each of the three;
    (b) payments reminded and not fully paid within 10 days for each of the three, except where
        the remaining unpaid amount is less than EUR 100 for each return period (read literally:
        the exception needs all three below EUR 100);
    (c) records withheld (any period). -/
def persistentFailure (last3 : List PeriodRecord) : Bool :=
  (decide (last3.length = 3) &&
    (last3.all (fun p => p.returnReminded && !p.filedWithin10) ||
     (last3.all (fun p => p.paymentReminded && decide (0 < p.unpaidAfter10Cents)) &&
      !last3.all (fun p => decide (p.unpaidAfter10Cents < unpaidFloorCents)))))
  || last3.any (·.recordsWithheld)

/-- Art. 58b(2)(b): three small shortfalls under EUR 100 are not persistent failure. -/
theorem small_shortfalls_not_persistent :
    persistentFailure (List.replicate 3 { paymentReminded := true, unpaidAfter10Cents := 9999 })
      = false := by decide

/-- Art. 58a: a taxable person who made no supplies under a scheme for two years is presumed to
    have ceased its activities (from 1 July 2028, rewritten by Reg 2025/518 for the new scheme). -/
def presumedCeasedOss (lastSupply today : Date) : Bool :=
  decide ((lastSupply.addMonths 24).toDays ≤ today.toDays)

/-- Arts. 60a and 63a: the Member State of identification sends the reminder on the tenth day
    after the return (resp. payment) was due. -/
def reminderDate (s : Scheme) (inPeriod : Date) : Date := (s.returnDue inPeriod).addDays 10

/-- Art. 61(1): returns for periods up to the second return period of 2021 are amended; later
    ones are corrected in a subsequent return. -/
def correctedInLaterReturn (periodStart : Date) : Bool :=
  decide ((⟨2021, 7, 1⟩ : Date).toDays ≤ periodStart.toDays)

/-- Art. 61(2) and Directive 2006/112 Arts. 364, 369g, 369t: corrections within three years of the
    date the initial return was due. -/
def correctionDeadline (s : Scheme) (inPeriod : Date) : Date := (s.returnDue inPeriod).addMonths 36

/-- Art. 60: amounts on special-scheme returns are not rounded; amounts are in cents here. -/
def returnAmountRounded : Bool := false

/-- Art. 57c: the Union scheme does not cover services supplied in a Member State where the
    taxable person has its business or a fixed establishment; they go in the domestic return. -/
def unionSchemeCovers (consumption : MemberState) (establishments : List MemberState) : Bool :=
  !establishments.contains consumption

/-! ## Dates (ViDA and later amendments) -/

/-- Milestones of the three acts after 10 December 2026. -/
def milestones : List (Date × String) :=
  [ (⟨2027, 8, 17⟩, "Reg 2026/1743: EPPO and OLAF access to VIES, OSS and CESOP data; Eurofisc reports"),
    (⟨2028, 7, 1⟩, "Reg 2025/517 Art. 2 and Impl. Reg 2025/518: transfer-of-own-goods scheme, Art. 28a platforms"),
    (⟨2029, 7, 1⟩, "Reg 2025/517 Art. 3"),
    (⟨2030, 7, 1⟩, "Reg 2025/517 Art. 4: central VIES (10-year storage); EPPO/OLAF access to it"),
    (⟨2031, 7, 1⟩, "Impl. Reg 2025/428 Art. 1: electronic VAT exemption certificate"),
    (⟨2032, 6, 30⟩, "end of EPPO/OLAF access to national VIES data"),
    (⟨2032, 7, 1⟩, "Reg 2025/517 Art. 5; Impl. Reg 2025/428 Art. 2 (paper certificate ends)") ]

/-- The milestones are in chronological order. -/
theorem milestones_sorted :
    (milestones.map (·.1.toDays)).Pairwise (· ≤ ·) := by decide

/-! ### Art. 30 of 32008L0009: entry into force -/

/-- Art. 30 of 32008L0009: publication in the Official Journal on 20 February 2008. -/
def art30Publication : EuLaw.Time.Date := ⟨2008, 2, 20⟩

/-- Art. 30 of 32008L0009: entry into force on the day of its publication, that is 20 February 2008. -/
def art30EntryIntoForce : EuLaw.Time.Date := ⟨2008, 2, 20⟩

/-- Art. 31 of 32008L0009: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art31Addressees : List String := ["Member States"]

/-! ### Art. 64 of 32011R0282: repeal -/

/-- Art. 64 of 32011R0282: Regulation (EC) No 1777/2005 is repealed. -/
def art64Repealed : String := "Regulation (EC) No 1777/2005"

/-- Art. 64 of 32011R0282: references to the repealed act are read as references to this act, in
    accordance with the correlation table in Annex IV. -/
def art64CorrelationAnnex : String := "Annex IV"

end EuLaw.Tax.VATAdmin

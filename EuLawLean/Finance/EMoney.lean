import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Finance.PaymentServices
import EuLawLean.Competition.MergerProcedure

/-!
# Electronic Money Directive 2009/110/EC (EMD2) (partial)

Directive 2009/110/EC of the European Parliament and of the Council of 16 September 2009 on the
taking up, pursuit and prudential supervision of the business of electronic money institutions
amending Directives 2005/60/EC and 2006/48/EC and repealing Directive 2000/46/EC, OJ L 267,
10.10.2009, p. 7, CELEX 32009L0110, ELI http://data.europa.eu/eli/dir/2009/110/oj.

## Version used and amendments checked (CELLAR, 11 December 2026)

* Consolidated version 02009L0110-20180113 (CELLAR), which incorporates M1, Article 111 of
  Directive (EU) 2015/2366 (PSD2): Art. 3(1) (Arts. 5, 11 to 17, 19(5) and (6) and 20 to 31 of
  PSD2 apply mutatis mutandis), Art. 3(4) second sentence and Art. 3(5) (agents and distributors
  under PSD2 Arts. 19 and 27 to 31), and the new Art. 18(4) (institutions active before
  13 January 2018 may continue until 13 July 2018 pending assessment). The original 2009 text
  lacks these changes; none of them touches Arts. 1, 2, 4, 5, 7, 9, 11 or 12.
* A SPARQL query on CELLAR (11 December 2026) records 32015L2366 as the only amending act, and
  "implicitly repeals" links from Directive 2013/36/EU and Directive (EU) 2015/849; those acts
  were not read here. From the two end-of-validity dates recorded for parts of the act
  (31 December 2013 and 25 June 2017) we infer that the links concern the amending Arts. 20
  (Directive 2006/48/EC) and 19 (Directive 2005/60/EC); this is an inference. CELLAR gives the Directive as in force (`in-force` 1, end of
  validity 31 December 9999) and records no repealing act. Corrigenda R(01) to R(05) (the last of
  19 November 2026) carry Polish, Danish, Spanish, Italian and Croatian titles only; their content
  was not read and the English text is taken as uncorrected.
* Payment services package: CELLAR lists the Commission proposals COM(2023) 366 and 367
  (52023PC0366, 52023PC0367) and documents 52026AG0013(01), 52026AG0013(02), 52026AG0014(01),
  52026AG0014(02), 52026PC0609 and 52026PC0610; no adopted act (sector 3) repealing or amending
  this Directive was found. Those documents were not checked; nothing of them is modelled.
* References to Directive 2007/64/EC are read as references to PSD2 under Art. 114 PSD2 and its
  correlation table (Annex II, read in this run): Art. 3 of 2007/64 corresponds to Art. 3 of PSD2
  (so Art. 1(4) and (5) refer to the limited-network exclusion Art. 3(k) and the electronic
  communications exclusion Art. 3(l) of PSD2, reused from `EuLaw.Finance.PaymentServices`),
  Art. 8(1) and (2) to Art. 9(1) and (2) (Methods A, B and C), Art. 9(1) and (2) to Art. 10(1)
  and (2) (safeguarding).

## Checked figures and rules

* Art. 1(1): five categories of electronic money issuer (credit institutions, electronic money
  institutions, post office giro institutions, the ECB and national central banks when not acting
  as monetary or other public authorities, Member States and their regional or local authorities
  acting as public authorities); Art. 1(3): waiver for institutions of Art. 2 of Directive
  2006/48/EC.
* Art. 1(4): no application to monetary value stored on instruments excluded by Art. 3(k) PSD2
  (premises or limited network, very limited range, single Member State social or tax
  instruments); Art. 1(5): nor to value used for transactions excluded by Art. 3(l) PSD2
  (EUR 50 per transaction, EUR 300 per month).
* Art. 2(2): electronic money is electronically (including magnetically) stored monetary value,
  a claim on the issuer, issued on receipt of funds for making payment transactions, accepted by
  a person other than the issuer; Art. 2(4): average outstanding electronic money is the average
  of end-of-day liabilities over the preceding six calendar months, calculated on the first
  calendar day of each month and applied for that month.
* Art. 3(3): prior notification of acquisitions or disposals of a qualifying holding and of
  changes reaching, exceeding or falling below 20 %, 30 % or 50 %, or making the institution a
  subsidiary or ending that; waiver for institutions with other business (Art. 6(1)(e)).
* Art. 4: initial capital of not less than EUR 350 000 at the time of authorisation.
* Art. 5(1): own funds never below the amount under paragraphs 2 to 5 or under Art. 4, whichever
  the higher; Art. 5(2): sum of the Method A, B or C requirement for payment services not linked
  to issuance and the Method D requirement; Art. 5(3): Method D, at least 2 % of the average
  outstanding electronic money; Art. 5(5): up to 20 % higher or lower; Art. 5(7): paragraphs 2
  and 3 may be disapplied under consolidated supervision. *Paysera LT*, C-389/17, judgment of
  16 January 2019 (CELEX 62017CJ0389, operative part read): services that trigger the issuance or
  redemption of electronic money in a single payment transaction are activities linked to the
  issuance (Method D, not Methods A to C).
* Art. 6(1): permitted activities (a) to (e); credit under (b) not granted from the funds
  received in exchange for electronic money; Art. 6(2): no deposits from the public; Art. 6(3):
  funds exchanged for electronic money without delay.
* Art. 7(1): safeguarding of funds received in exchange for electronic money (Art. 10(1) PSD2,
  read in its wording as amended by Regulation (EU) 2024/886, now names electronic money
  institutions directly and gives the two methods); funds received by
  payment instrument safeguarded once credited and in any event no later than five business
  days after issuance; Art. 7(2): secure, low-risk assets are items with a specific risk capital
  charge no higher than 1,6 %, excluding "other qualifying items", and units of UCITS investing
  solely in such assets, unless the authority excludes them; Art. 7(4): the Member State may
  determine the method.
* Art. 9(1): optional waiver for legal persons with average outstanding electronic money not
  above a national limit and in any event not above EUR 5 000 000, whose managers have no
  conviction for money laundering, terrorist financing or other financial crimes; Art. 9(2):
  head office in the Member State of business; Art. 9(6): authorisation to be sought within 30
  calendar days once the conditions are no longer met; Art. 9(9): notification by
  30 April 2011.
* Art. 10: only electronic money issuers may issue electronic money, without prejudice to
  Art. 18.
* Art. 11(1) and (2): issuance at par value on receipt of funds; redemption at any moment and at
  par value; Art. 11(4): a redemption fee only if stated in the contract and only (a) before
  termination, (b) on early termination by the holder of a fixed-term contract, (c) more than one
  year after termination; proportionate and commensurate with actual costs; Art. 11(5): partial
  or whole redemption before termination; Art. 11(6): total value on or up to one year after
  termination; Art. 11(7): non-consumer acceptors under their contract.
* Art. 12: no interest or other benefit related to the length of time of holding.
* Art. 18: transitional regimes ending on 30 October 2011 (paragraph 1), 30 April 2012
  (paragraph 3) and 13 July 2018 (paragraph 4, PSD2).
* Art. 21: Directive 2000/46/EC repealed with effect from 30 April 2011; Art. 22(1): transposition
  and application from 30 April 2011; Art. 23: entry into force on the 20th day following
  publication (OJ of 10 October 2009), so on 30 October 2009 (CELLAR agrees).

## Assumptions

* Method D is rounded up to the cent, so that the rounded amount is "at least" 2 %
  (`methodD_sufficient`); the Art. 5(5) adjustments round the change down, so they never exceed
  20 %.
* The Art. 5(5) adjustment applies to the whole paragraph 2 amount (sum of the methods), not to
  each method separately.
* Under Art. 5(7) (paragraphs 2 and 3 disapplied) only the Art. 4 floor of Art. 5(1) remains.
* The Method A, B or C requirement (PSD2 Art. 9) is an input; the representative portion of
  Art. 5(4) and Art. 9(1) second subparagraph is not modelled (the average is an input).
* Art. 2(4): the average is the floor of the arithmetic mean of the end-of-day totals of the
  window; the window runs from the first day of the sixth preceding calendar month to the last
  day of the preceding month.
* Art. 18: the end dates (30 October 2011, 30 April 2012, 13 July 2018) are inclusive.
* Art. 3(3): a threshold is crossed when the position changes from below it to at or above it,
  or back (as in the Transparency module); a move from exactly 20 % to 25 % is not a crossing.
* Art. 7(1): "business days" (point 27 of Art. 4 of 2007/64, read via Art. 114 PSD2) are taken as
  the days other than Saturdays, Sundays and the listed holidays.
* Art. 9(6): the 30 calendar days are counted under Regulation 1182/71 (from the day after the
  conditions cease, extended to the next working day).
* Art. 11: "one year after the date of termination" is `addMonths 12`; the request on the
  anniversary is "up to one year" (11(6)), the next day "more than one year" (11(4)(c)).
* Qualitative conditions (conviction of managers, proportionality of fees, membership of an
  asset category of Directive 2006/49/EC, the elements of the definition of electronic money)
  are Boolean inputs. References to Directives 2006/48/EC and 2006/49/EC are kept as in the text;
  their successors (Regulation 575/2013, Directive 2013/36/EU) were not read.

Not modelled: Art. 3(1), (2), (4) and (5) (PSD2 provisions applying mutatis mutandis), Art. 5(4)
and (6), Art. 6(4), Art. 7(3), Art. 8 (third-country branches), Art. 9(3), (4), (7), (8),
Arts. 13 to 17 (redress, implementing measures, committee, harmonisation, review), Arts. 19 and
20 (amendments to other Directives).
-/

namespace EuLaw.Finance.EMoney

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Competition.MergerProcedure (addWorkingDays add_le_addWorkingDays
  addWorkingDays_mono_days)

/-- Helper for Arts. 4, 5 and 9: EUR amount in cents. -/
def eur (n : Nat) : Nat := n * 100

/-! ## Dates (Arts. 18, 21, 22 and 23) -/

/-- Art. 23: publication in OJ L 267 of 10 October 2009. -/
def published : Date := ⟨2009, 10, 10⟩

/-- Art. 23: entry into force on the 20th day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 23: the Directive entered into force on 30 October 2009. -/
theorem inForce_eq : inForce = ⟨2009, 10, 30⟩ := by decide

/-- Art. 22(1): transposition deadline and date of application, 30 April 2011; Art. 21: repeal
    of Directive 2000/46/EC with effect from the same day; Art. 18(1) and (3): cut-off date. -/
def application : Date := ⟨2011, 4, 30⟩

/-- Art. 21: Directive 2000/46/EC is repealed from 30 April 2011. -/
def directive2000_46Repealed (d : Date) : Bool := decide (application ≤ d)

/-- Art. 9(9): notification of the use of the waiver by 30 April 2011. -/
def art9NotificationDeadline : Date := ⟨2011, 4, 30⟩

/-- Art. 18: the three transitional regimes. -/
inductive Transition where
  /-- Art. 18(1): institutions active before 30 April 2011 under Directive 2000/46/EC. -/
  | art18_1
  /-- Art. 18(3): institutions under the Art. 8 waiver of Directive 2000/46/EC. -/
  | art18_3
  /-- Art. 18(4) (inserted by PSD2): institutions active before 13 January 2018. -/
  | art18_4
  deriving DecidableEq, Repr

/-- Art. 18: last day on which the institution may continue without authorisation under this
    Directive: 30 October 2011 (paragraph 1, assessment date), 30 April 2012 (paragraph 3),
    13 July 2018 (paragraph 4). -/
def Transition.endDate : Transition → Date
  | .art18_1 => ⟨2011, 10, 30⟩
  | .art18_3 => ⟨2012, 4, 30⟩
  | .art18_4 => ⟨2018, 7, 13⟩

/-- Art. 18: date before which the activity must have been taken up. -/
def Transition.startedBefore : Transition → Date
  | .art18_1 => ⟨2011, 4, 30⟩
  | .art18_3 => ⟨2011, 4, 30⟩
  | .art18_4 => ⟨2018, 1, 13⟩

/-- Art. 18: on day `d`, an institution that took up activities on `started` may continue
    without authorisation and without Title II. -/
def Transition.exempt (t : Transition) (started d : Date) : Bool :=
  decide (started < t.startedBefore) && decide (d ≤ t.endDate)

/-- Art. 18: every transitional regime ends after its starting cut-off. -/
theorem Transition.dates_ordered (t : Transition) : t.startedBefore < t.endDate := by
  cases t <;> decide

/-- Art. 18: from 14 July 2018 no transitional regime applies. -/
theorem transitions_over (t : Transition) (started d : Date) (h : (⟨2018, 7, 14⟩ : Date) ≤ d) :
    t.exempt started d = false := by
  have h' : (Date.toDays ⟨2018, 7, 14⟩) ≤ d.toDays := h
  have e1 : Date.toDays ⟨2018, 7, 14⟩ = Date.toDays ⟨2018, 7, 13⟩ + 1 := by decide
  have e2 : Date.toDays ⟨2012, 4, 30⟩ ≤ Date.toDays ⟨2018, 7, 13⟩ := by decide
  have e3 : Date.toDays ⟨2011, 10, 30⟩ ≤ Date.toDays ⟨2018, 7, 13⟩ := by decide
  have hn : ∀ e : Date, e.toDays ≤ Date.toDays ⟨2018, 7, 13⟩ → ¬ d ≤ e := by
    intro e he hd
    have : d.toDays ≤ e.toDays := hd
    omega
  cases t <;> simp only [Transition.exempt, Transition.endDate, Bool.and_eq_false_iff,
    decide_eq_false_iff_not] <;> right
  · exact decide_eq_false (hn _ e3)
  · exact decide_eq_false (hn _ e2)
  · exact decide_eq_false (hn _ (Nat.le_refl _))

/-! ## Electronic money issuers (Arts. 1(1), 1(3), 9 and 10) -/

/-- Art. 1(1), 1(3) and 9: the kind of person issuing. -/
inductive Issuer where
  /-- Art. 1(1)(a): credit institution, including a Union branch of a third-country one. -/
  | creditInstitution
  /-- Art. 1(1)(b): electronic money institution authorised under Title II. -/
  | emi
  /-- Art. 1(1)(c): post office giro institution entitled under national law. -/
  | postOfficeGiro
  /-- Art. 1(1)(d): the ECB or a national central bank; the flag says whether it acts as a
      monetary or other public authority. -/
  | centralBank (asMonetaryAuthority : Bool)
  /-- Art. 1(1)(e): a Member State or a regional or local authority; the flag says whether it
      acts as a public authority. -/
  | publicAuthority (asPublicAuthority : Bool)
  /-- Art. 1(3): an institution of Art. 2 of Directive 2006/48/EC benefiting from the waiver. -/
  | waivedArt1_3
  /-- Art. 9: legal person registered under the optional exemption. -/
  | registeredArt9
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(3): electronic money issuers are the entities of Art. 1(1), the institutions waived
    under Art. 1(3) and the legal persons registered under Art. 9. -/
def Issuer.isEMoneyIssuer : Issuer → Bool
  | .creditInstitution | .emi | .postOfficeGiro | .waivedArt1_3 | .registeredArt9 => true
  | .centralBank asMonetary => !asMonetary
  | .publicAuthority asPublic => asPublic
  | .other => false

/-- Art. 10: only electronic money issuers may issue electronic money, without prejudice to the
    Art. 18 transitional regimes (given as the regime and the start of the activity). -/
def mayIssue (i : Issuer) (transition : Option (Transition × Date)) (d : Date) : Bool :=
  i.isEMoneyIssuer || match transition with
    | some (t, started) => t.exempt started d
    | none => false

/-- Art. 10: since 14 July 2018, issuing requires being an electronic money issuer. -/
theorem mayIssue_iff (i : Issuer) (tr : Option (Transition × Date)) (d : Date)
    (h : (⟨2018, 7, 14⟩ : Date) ≤ d) : mayIssue i tr d = i.isEMoneyIssuer := by
  unfold mayIssue
  cases tr with
  | none => simp
  | some p => simp [transitions_over p.1 p.2 d h]

/-! ## Definition and exclusions (Arts. 1(4), 1(5) and 2(2)) -/

/-- Art. 2(2): the elements of the definition of electronic money, as inputs. -/
structure Product where
  /-- Electronically, including magnetically, stored monetary value. -/
  storedElectronically : Bool
  /-- Represented by a claim on the issuer. -/
  claimOnIssuer : Bool
  /-- Issued on receipt of funds. -/
  issuedOnReceiptOfFunds : Bool
  /-- For the purpose of making payment transactions. -/
  forPaymentTransactions : Bool
  /-- Accepted by a natural or legal person other than the issuer. -/
  acceptedByThirdParty : Bool
  /-- Funds received by a payment institution, not accompanied by a payment order and left on a
      payment account it operates (*ABC Projektai*, C-661/22). -/
  paymentAccountBalance : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2): the product meets the definition. *ABC Projektai*, C-661/22, judgment of
    22 February 2024 (CELEX 62022CJ0661, operative part read): funds received by a payment
    institution, not immediately accompanied by a payment order and remaining on a payment
    account it operates, are a payment service under Art. 4(3) PSD2 and not issuance of
    electronic money under Art. 2(2). -/
def Product.meetsDefinition (p : Product) : Bool :=
  p.storedElectronically && p.claimOnIssuer && p.issuedOnReceiptOfFunds &&
    p.forPaymentTransactions && p.acceptedByThirdParty && !p.paymentAccountBalance

/-- Art. 1(4), read with Art. 3(k) PSD2 (Art. 114 PSD2): the three limited-use conditions. -/
inductive LimitedUse where
  /-- Art. 3(k)(i) PSD2: only in the issuer's premises or within a limited network of service
      providers under direct commercial agreement with a professional issuer. -/
  | premisesOrLimitedNetwork
  /-- Art. 3(k)(ii) PSD2: only for a very limited range of goods or services. -/
  | veryLimitedRange
  /-- Art. 3(k)(iii) PSD2: valid only in a single Member State, regulated by a public authority
      for specific social or tax purposes. -/
  | socialOrTaxPurpose
  deriving DecidableEq, Repr

/-- Arts. 1(4) and 1(5): the facts relevant to the two exclusions. -/
structure Use where
  /-- Art. 1(4): the instrument meets one of the Art. 3(k) PSD2 conditions, if any. -/
  limitedUse : Option LimitedUse
  /-- Art. 1(5): the payment transaction by an electronic communications provider, if any. -/
  ecPayment : Option PaymentServices.ECPayment
  deriving Repr

/-- Art. 1(4): value stored on a limited-use instrument is outside the Directive. -/
def Use.excludedArt1_4 (u : Use) : Bool := u.limitedUse.isSome

/-- Art. 1(5): value used for a transaction excluded by Art. 3(l) PSD2 is outside the
    Directive (limits reused from `PaymentServices.ECPayment.excluded`). -/
def Use.excludedArt1_5 (u : Use) : Bool :=
  match u.ecPayment with
  | some p => p.excluded
  | none => false

/-- Arts. 1(4), 1(5) and 2(2): the value is electronic money governed by the Directive. -/
def isEMoney (p : Product) (u : Use) : Bool :=
  p.meetsDefinition && !u.excludedArt1_4 && !u.excludedArt1_5

/-- Art. 2(2): electronic money always meets the definition. -/
theorem isEMoney_meets (p : Product) (u : Use) (h : isEMoney p u = true) :
    p.meetsDefinition = true := by
  simp only [isEMoney, Bool.and_eq_true] at h
  exact h.1.1

/-- Art. 1(4): a limited-network instrument is never electronic money under the Directive. -/
theorem limitedUse_excluded (p : Product) (u : Use) (l : LimitedUse) (h : u.limitedUse = some l) :
    isEMoney p u = false := by
  simp [isEMoney, Use.excludedArt1_4, h]

/-- Art. 1(5) with Art. 3(l) PSD2: a payment above EUR 50 is not excluded. -/
theorem ec_large_not_excluded (u : Use) (q : PaymentServices.ECPayment)
    (hq : u.ecPayment = some q) (h : PaymentServices.ecSingleLimit < q.amount) :
    u.excludedArt1_5 = false := by
  simp only [Use.excludedArt1_5, hq]
  exact PaymentServices.ec_over_single q h

/-- Art. 2(2) and C-661/22: a payment account balance is not electronic money. -/
theorem paymentAccount_not_emoney (p : Product) (u : Use) (h : p.paymentAccountBalance = true) :
    isEMoney p u = false := by
  simp [isEMoney, Product.meetsDefinition, h]

/-! ## Average outstanding electronic money (Art. 2(4)) -/

/-- Art. 2(4): average of the end-of-day totals of financial liabilities related to electronic
    money over the window (floor of the mean; 0 for an empty window). -/
def averageOutstanding (daily : List Nat) : Nat := daily.sum / daily.length

/-- Helper for Art. 2(4): a list bounded by `b` sums to at most its length times `b`. -/
theorem sum_le_length_mul (b : Nat) : ∀ (l : List Nat), (∀ x ∈ l, x ≤ b) → l.sum ≤ l.length * b
  | [], _ => by simp
  | x :: xs, h => by
    have hx : x ≤ b := h x (by simp)
    have ih := sum_le_length_mul b xs (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons, List.length_cons, Nat.succ_mul]
    omega

/-- Art. 2(4): if every end-of-day total is at most `b`, so is the average. -/
theorem averageOutstanding_le (b : Nat) (l : List Nat) (h : ∀ x ∈ l, x ≤ b) :
    averageOutstanding l ≤ b :=
  Nat.div_le_of_le_mul (sum_le_length_mul b l h)

/-- Art. 2(4): first day of the six-calendar-month window for the average calculated on the
    first day of month `m` of year `y`. -/
def windowStart (y m : Nat) : Date :=
  if 6 < m then ⟨y, m - 6, 1⟩ else ⟨y - 1, m + 6, 1⟩

/-- Art. 2(4): number of calendar days in the window (up to the last day of the preceding
    month). -/
def windowDays (y m : Nat) : Nat := (Date.mk y m 1).toDays - (windowStart y m).toDays

/-- Art. 2(4): the window covers exactly six calendar months: six months after its start is the
    calculation day. -/
theorem windowStart_addMonths (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) (hy : 1 ≤ y) :
    (windowStart y m).addMonths 6 = ⟨y, m, 1⟩ := by
  have hd := daysInMonth_pos y m h1 h2
  unfold windowStart Date.addMonths
  split
  · have e1 : (y * 12 + (m - 6 - 1) + 6) / 12 = y := by omega
    have e2 : (y * 12 + (m - 6 - 1) + 6) % 12 + 1 = m := by omega
    simp only [e1, e2, Nat.min_eq_left hd]
  · have e1 : ((y - 1) * 12 + (m + 6 - 1) + 6) / 12 = y := by omega
    have e2 : ((y - 1) * 12 + (m + 6 - 1) + 6) % 12 + 1 = m := by omega
    simp only [e1, e2, Nat.min_eq_left hd]

/-! ## Initial capital and own funds (Arts. 4 and 5) -/

/-- Art. 4: initial capital of not less than EUR 350 000 at the time of authorisation. -/
def initialCapital : Nat := eur 350000

/-- Art. 4: the initial capital condition at authorisation. -/
def initialCapitalMet (capitalAtAuthorisation : Nat) : Bool :=
  decide (initialCapital ≤ capitalAtAuthorisation)

/-- Art. 5(3): Method D rate, 2 %, in basis points. -/
def methodDRateBp : Nat := 200

/-- Art. 5(3): Method D, 2 % of the average outstanding electronic money, rounded up to the
    cent. -/
def methodD (avg : Nat) : Nat := (avg * methodDRateBp + 9999) / 10000

/-- Art. 5(3): the rounded Method D amount is at least 2 % of the average. -/
theorem methodD_sufficient (avg : Nat) : avg * 2 ≤ methodD avg * 100 := by
  unfold methodD methodDRateBp; omega

/-- Art. 5(3): Method D exceeds 2 % by less than one cent. -/
theorem methodD_tight (avg : Nat) : methodD avg * 100 < avg * 2 + 100 := by
  unfold methodD methodDRateBp; omega

/-- Art. 5(3): more electronic money outstanding, higher Method D amount. -/
theorem methodD_mono {a b : Nat} (h : a ≤ b) : methodD a ≤ methodD b := by
  unfold methodD methodDRateBp; omega

/-- Art. 5(5): adjustment by the competent authority, in basis points of the paragraph 2
    amount. -/
inductive Adjustment where
  /-- No adjustment. -/
  | none
  /-- Up to 20 % higher. -/
  | up (bp : Nat)
  /-- Up to 20 % lower. -/
  | down (bp : Nat)
  deriving DecidableEq, Repr

/-- Art. 5(5): the adjustment is within 20 % (2 000 basis points). -/
def Adjustment.valid : Adjustment → Bool
  | .none => true
  | .up bp => decide (bp ≤ 2000)
  | .down bp => decide (bp ≤ 2000)

/-- Art. 5(5): the adjusted amount (the change rounded down). -/
def Adjustment.apply : Adjustment → Nat → Nat
  | .none, x => x
  | .up bp, x => x + x * bp / 10000
  | .down bp, x => x - x * bp / 10000

/-- Helper for Art. 5(5): a reduction of at most 100 % is monotone. -/
theorem sub_part_mono {x y b : Nat} (hb : b ≤ 10000) (h : x ≤ y) :
    x - x * b / 10000 ≤ y - y * b / 10000 := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  have h1 : (x + d) * b ≤ x * b + d * 10000 := by
    rw [Nat.add_mul]; exact Nat.add_le_add_left (Nat.mul_le_mul_left d hb) _
  have h2 : (x + d) * b / 10000 ≤ x * b / 10000 + d := by
    calc (x + d) * b / 10000 ≤ (x * b + d * 10000) / 10000 := Nat.div_le_div_right h1
      _ = x * b / 10000 + d := Nat.add_mul_div_right _ _ (by decide)
  have h3 : x * b / 10000 ≤ x := by
    apply Nat.div_le_of_le_mul
    calc x * b ≤ x * 10000 := Nat.mul_le_mul_left x hb
      _ = 10000 * x := Nat.mul_comm _ _
  generalize x * b / 10000 = p at h2 h3 ⊢
  generalize (x + d) * b / 10000 = q at h2 ⊢
  omega

/-- Art. 5(5): a valid adjustment preserves the order of amounts. -/
theorem Adjustment.apply_mono (a : Adjustment) (hv : a.valid = true) {x y : Nat} (h : x ≤ y) :
    a.apply x ≤ a.apply y := by
  cases a with
  | none => exact h
  | up bp => exact Nat.add_le_add h (Nat.div_le_div_right (Nat.mul_le_mul_right bp h))
  | down bp =>
    have hb : bp ≤ 2000 := by simpa [Adjustment.valid] using hv
    exact sub_part_mono (Nat.le_trans hb (by decide)) h

/-- Art. 5(5): a reduction never raises, an increase never lowers the amount. -/
theorem Adjustment.down_le_up (x b c : Nat) :
    (Adjustment.down b).apply x ≤ x ∧ x ≤ (Adjustment.up c).apply x := by
  simp only [Adjustment.apply]; omega

/-- Art. 5(5): a valid increase adds at most 20 %. -/
theorem Adjustment.up_bound (bp x : Nat) (hv : (Adjustment.up bp).valid = true) :
    (Adjustment.up bp).apply x ≤ x + x * 2000 / 10000 := by
  have hb : bp ≤ 2000 := by simpa [Adjustment.valid] using hv
  exact Nat.add_le_add_left (Nat.div_le_div_right (Nat.mul_le_mul_left x hb)) x

/-- Art. 5: the facts for the own funds requirement of an electronic money institution. -/
structure OwnFundsCase where
  /-- Art. 2(4): average outstanding electronic money, in cents. -/
  avgOutstanding : Nat
  /-- Art. 5(2) first subparagraph: requirement for payment services not linked to issuance
      under Method A, B or C (Art. 9 PSD2), in cents; an input. -/
  paymentServicesReq : Nat
  /-- Art. 5(5): adjustment by the competent authority. -/
  adjustment : Adjustment
  /-- Art. 5(7): paragraphs 2 and 3 disapplied under consolidated supervision. -/
  consolidatedWaiver : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2) third subparagraph: sum of the payment services and Method D requirements (nil
    under Art. 5(7)). -/
def OwnFundsCase.para2Amount (c : OwnFundsCase) : Nat :=
  if c.consolidatedWaiver then 0 else c.paymentServicesReq + methodD c.avgOutstanding

/-- Art. 5(5): the paragraph 2 amount as adjusted by the competent authority. -/
def OwnFundsCase.para2to5Amount (c : OwnFundsCase) : Nat := c.adjustment.apply c.para2Amount

/-- Art. 5(1): own funds never below the paragraphs 2 to 5 amount or the Art. 4 amount,
    whichever the higher. -/
def OwnFundsCase.requirement (c : OwnFundsCase) : Nat := max initialCapital c.para2to5Amount

/-- Art. 5(1): compliance of the own funds held. -/
def OwnFundsCase.complies (c : OwnFundsCase) (ownFunds : Nat) : Bool :=
  decide (c.requirement ≤ ownFunds)

/-- Art. 5(1): the requirement is never below the Art. 4 initial capital, whatever the
    adjustment, even at 20 % lower and under Art. 5(7). -/
theorem requirement_ge_initial (c : OwnFundsCase) : initialCapital ≤ c.requirement :=
  Nat.le_max_left _ _

/-- Art. 5(1): the requirement is never below the adjusted paragraph 2 amount. -/
theorem requirement_ge_para2to5 (c : OwnFundsCase) : c.para2to5Amount ≤ c.requirement :=
  Nat.le_max_right _ _

/-- Helper for Art. 5(1): `max` is monotone in its second argument. -/
theorem max_mono_right (a : Nat) {x y : Nat} (h : x ≤ y) : max a x ≤ max a y := by
  rw [Nat.max_def, Nat.max_def]; split <;> split <;> omega

/-- Art. 5: the requirement is monotone in the average outstanding electronic money and in the
    payment services requirement, for the same (valid) adjustment and waiver. -/
theorem requirement_mono (c d : OwnFundsCase) (hadj : c.adjustment = d.adjustment)
    (hw : c.consolidatedWaiver = d.consolidatedWaiver) (hv : c.adjustment.valid = true)
    (ha : c.avgOutstanding ≤ d.avgOutstanding) (hp : c.paymentServicesReq ≤ d.paymentServicesReq) :
    c.requirement ≤ d.requirement := by
  have h2 : c.para2Amount ≤ d.para2Amount := by
    unfold OwnFundsCase.para2Amount
    rw [hw]
    split
    · exact Nat.le_refl _
    · exact Nat.add_le_add hp (methodD_mono ha)
  unfold OwnFundsCase.requirement OwnFundsCase.para2to5Amount
  rw [← hadj]
  exact max_mono_right _ (c.adjustment.apply_mono hv h2)

/-- Art. 5(1) and (3): with no other business, no adjustment and no waiver, the requirement is
    2 % of the average once the average reaches EUR 17 500 000. -/
theorem requirement_methodD (avg : Nat) (h : eur 17500000 ≤ avg) :
    (OwnFundsCase.mk avg 0 .none false).requirement = methodD avg := by
  have hm : initialCapital ≤ methodD avg := by
    have := methodD_mono h
    have e : methodD (eur 17500000) = initialCapital := by decide
    omega
  simp only [OwnFundsCase.requirement, OwnFundsCase.para2to5Amount, OwnFundsCase.para2Amount,
    Adjustment.apply, Nat.zero_add, Bool.false_eq_true, ↓reduceIte]
  exact Nat.max_eq_right hm

/-- Art. 5(1) and Art. 4: below EUR 17 500 000 outstanding (and nothing else), the Art. 4
    amount governs. -/
theorem requirement_floor (avg : Nat) (h : avg ≤ eur 17500000) :
    (OwnFundsCase.mk avg 0 .none false).requirement = initialCapital := by
  have hm : methodD avg ≤ initialCapital := by
    have := methodD_mono h
    have e : methodD (eur 17500000) = initialCapital := by decide
    omega
  simp only [OwnFundsCase.requirement, OwnFundsCase.para2to5Amount, OwnFundsCase.para2Amount,
    Adjustment.apply, Nat.zero_add, Bool.false_eq_true, ↓reduceIte]
  exact Nat.max_eq_left hm

/-- Art. 5(1): counterexample to proportionality: EUR 1 million and EUR 10 million outstanding
    carry the same requirement (the Art. 4 floor). -/
theorem requirement_not_proportional :
    (OwnFundsCase.mk (eur 1000000) 0 .none false).requirement =
      (OwnFundsCase.mk (eur 10000000) 0 .none false).requirement := by decide

/-- Art. 5(7): under consolidated supervision only the Art. 4 floor is left (assumption). -/
theorem consolidated_floor (c : OwnFundsCase) (h : c.consolidatedWaiver = true) :
    c.requirement = initialCapital := by
  cases ha : c.adjustment <;>
    simp [OwnFundsCase.requirement, OwnFundsCase.para2to5Amount, OwnFundsCase.para2Amount, h,
      ha, Adjustment.apply, initialCapital, eur]

/-- Arts. 5, 9 and 18: the regime of the issuing legal person. -/
inductive Status where
  /-- Authorised electronic money institution (Title II). -/
  | authorised
  /-- Art. 9: registered legal person; the flag says whether the Member State waived Arts. 4
      and 5. -/
  | registeredArt9 (art4And5Waived : Bool)
  /-- Art. 18: institution in a transitional regime, Title II not applicable. -/
  | transitional
  deriving DecidableEq, Repr

/-- Arts. 5, 9(1) and 18: the own funds requirement under the Directive, if any (`none`: left
    to national law or not applicable). -/
def requiredOwnFunds : Status → OwnFundsCase → Option Nat
  | .authorised, c => some c.requirement
  | .registeredArt9 false, c => some c.requirement
  | .registeredArt9 true, _ => none
  | .transitional, _ => none

/-- Art. 5(1): for an authorised institution the requirement is never below EUR 350 000. -/
theorem authorised_floor (c : OwnFundsCase) (r : Nat)
    (h : requiredOwnFunds .authorised c = some r) : initialCapital ≤ r := by
  simp only [requiredOwnFunds, Option.some.injEq] at h
  rw [← h]; exact requirement_ge_initial c

/-- Art. 9(1): counterexample, a registered person whose Arts. 4 and 5 are waived has no
    Directive floor; nor has an institution under Art. 18. -/
theorem no_floor_when_waived (c : OwnFundsCase) :
    requiredOwnFunds (.registeredArt9 true) c = none ∧ requiredOwnFunds .transitional c = none :=
  ⟨rfl, rfl⟩

/-! ## Qualifying holdings (Art. 3(3)) -/

/-- Art. 3(3): thresholds of 20 %, 30 % and 50 %, in basis points. -/
def holdingThresholds : List Nat := [2000, 3000, 5000]

/-- Art. 3(3): a change from `before` to `after` reaches, exceeds or falls below `th`. -/
def crosses (before after th : Nat) : Bool :=
  (decide (before < th) && decide (th ≤ after)) || (decide (after < th) && decide (th ≤ before))

/-- Art. 3(3): prior notification is needed for the acquisition or disposal of a qualifying
    holding (an input), a change crossing a threshold, or the institution becoming or ceasing
    to be a subsidiary; the Member State may waive it for institutions with other business
    (Art. 6(1)(e), sixth subparagraph). -/
def mustNotify (before after : Nat) (qualifyingAcqOrDisp subsidiaryChange waived : Bool) :
    Bool :=
  !waived && (qualifyingAcqOrDisp || subsidiaryChange || holdingThresholds.any (crosses before after))

/-- Art. 3(3): crossing is symmetric (increase or reduction). -/
theorem crosses_symm (a b th : Nat) : crosses a b th = crosses b a th := by
  unfold crosses; cases decide (a < th) <;> cases decide (th ≤ b) <;>
    cases decide (b < th) <;> cases decide (th ≤ a) <;> rfl

/-- Art. 3(3): no change, no crossing. -/
theorem crosses_refl (a th : Nat) : crosses a a th = false := by
  unfold crosses
  by_cases h : a < th
  · simp [h, Nat.not_le.mpr h]
  · simp [h]

/-! ## Activities (Art. 6) -/

/-- Art. 6: activities of an electronic money institution. -/
inductive Activity where
  /-- Issuing electronic money. -/
  | issuing
  /-- Art. 6(1)(a): payment services. -/
  | paymentServices
  /-- Art. 6(1)(b): credit related to payment services; the flag says whether it is granted
      from the funds received in exchange for electronic money. -/
  | credit (fromEMoneyFunds : Bool)
  /-- Art. 6(1)(c): operational and closely related ancillary services. -/
  | operational
  /-- Art. 6(1)(d): operation of payment systems. -/
  | paymentSystems
  /-- Art. 6(1)(e): other business activities. -/
  | otherBusiness
  /-- Art. 6(2): taking deposits or other repayable funds from the public. -/
  | deposits
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): the activity is permitted (conditions of Art. 6(1)(b) and the applicable
    law of Art. 6(1)(e) assumed met). -/
def Activity.permitted : Activity → Bool
  | .credit fromEMoneyFunds => !fromEMoneyFunds
  | .deposits => false
  | _ => true

/-- Art. 6(2): an electronic money institution never takes deposits. -/
theorem deposits_prohibited : Activity.permitted .deposits = false := rfl

/-! ## Safeguarding (Art. 7) -/

/-- Art. 7(1), second and third sentences: funds received by payment instrument must be
    safeguarded when credited (day number `credited`) and in any event by the fifth business
    day after issuance. -/
def safeguardDeadline (hol : List Date) (issuance : Date) (credited : Nat) : Nat :=
  min credited (addWorkingDays hol issuance.toDays 5)

/-- Art. 7(1): never later than five business days after issuance. -/
theorem safeguard_le_five (hol : List Date) (issuance : Date) (credited : Nat) :
    safeguardDeadline hol issuance credited ≤ addWorkingDays hol issuance.toDays 5 :=
  Nat.min_le_right _ _

/-- Art. 7(1): five business days are at least five calendar days. -/
theorem five_business_days_ge (hol : List Date) (issuance : Date) :
    issuance.toDays + 5 ≤ addWorkingDays hol issuance.toDays 5 :=
  add_le_addWorkingDays hol _ 5

/-- Art. 7(1) with Art. 10(1) PSD2 (Art. 9(1) of 2007/64, via Art. 114 PSD2): the two
    safeguarding methods. -/
inductive SafeguardMethod where
  /-- Segregation in a separate account or in secure, low-risk assets. -/
  | segregation
  /-- Insurance policy or comparable guarantee. -/
  | insuranceOrGuarantee
  deriving DecidableEq, Repr

/-- Art. 7(4): the Member State or authority may determine the method; otherwise both are
    open. -/
def methodAllowed (imposed : Option SafeguardMethod) (m : SafeguardMethod) : Bool :=
  match imposed with
  | none => true
  | some i => i == m

/-- Art. 7(2): candidate assets for the investment of safeguarded funds. -/
inductive Asset where
  /-- An item of Table 1 of point 14 of Annex I to Directive 2006/49/EC, with its specific risk
      capital charge in basis points and whether it is an "other qualifying item" (point 15). -/
  | table1 (specificRiskBp : Nat) (otherQualifying : Bool)
  /-- Units of a UCITS investing solely in assets of the first subparagraph. -/
  | ucitsSolelyEligible
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 7(2): the maximum specific risk capital charge, 1,6 %, in basis points. -/
def maxSpecificRiskBp : Nat := 160

/-- Art. 7(2): the asset is secure and low-risk, unless the authority excludes it in exceptional
    circumstances (third subparagraph). -/
def Asset.secureLowRisk (a : Asset) (authorityExcludes : Bool) : Bool :=
  !authorityExcludes && match a with
    | .table1 r oq => decide (r ≤ maxSpecificRiskBp) && !oq
    | .ucitsSolelyEligible => true
    | .other => false

/-- Art. 7(2): an item with a specific risk charge above 1,6 % is never eligible. -/
theorem high_charge_ineligible (r : Nat) (oq ex : Bool) (h : maxSpecificRiskBp < r) :
    (Asset.table1 r oq).secureLowRisk ex = false := by
  have : ¬ r ≤ maxSpecificRiskBp := Nat.not_le.mpr h
  simp [Asset.secureLowRisk, this]

/-! ## Optional exemptions (Art. 9) -/

/-- Art. 9(1)(a): the ceiling on the national limit, EUR 5 000 000. -/
def art9Ceiling : Nat := eur 5000000

/-- Art. 9(1) and (2): a legal person applying for registration. -/
structure SmallIssuer where
  /-- Art. 2(4): average outstanding electronic money of the total business, in cents. -/
  avgOutstanding : Nat
  /-- Art. 9(1)(a): the limit set by the Member State, in cents. -/
  nationalLimit : Nat
  /-- Art. 9(1)(b): a manager convicted of money laundering, terrorist financing or other
      financial crimes. -/
  managerConvicted : Bool
  /-- Art. 9(2): head office in the Member State where the business is actually pursued. -/
  headOfficeWhereBusiness : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1)(a): the effective limit, the national limit capped at EUR 5 000 000. -/
def SmallIssuer.limit (s : SmallIssuer) : Nat := min s.nationalLimit art9Ceiling

/-- Art. 9(1) and (2): the person may be registered under the optional exemption. -/
def SmallIssuer.eligible (s : SmallIssuer) : Bool :=
  decide (s.avgOutstanding ≤ s.limit) && !s.managerConvicted && s.headOfficeWhereBusiness

/-- Art. 9(1)(a): no registrant has more than EUR 5 000 000 outstanding, whatever the national
    limit. -/
theorem eligible_le_ceiling (s : SmallIssuer) (h : s.eligible = true) :
    s.avgOutstanding ≤ art9Ceiling := by
  simp only [SmallIssuer.eligible, SmallIssuer.limit, Bool.and_eq_true] at h
  exact Nat.le_trans (of_decide_eq_true h.1.1) (Nat.min_le_right _ _)

/-- Art. 9(1)(a): eligibility is kept when the average falls. -/
theorem eligible_mono (s : SmallIssuer) (a : Nat) (ha : a ≤ s.avgOutstanding)
    (h : s.eligible = true) : { s with avgOutstanding := a }.eligible = true := by
  simp only [SmallIssuer.eligible, SmallIssuer.limit, Bool.and_eq_true] at h ⊢
  exact ⟨⟨decide_eq_true (Nat.le_trans ha (of_decide_eq_true h.1.1)), h.1.2⟩, h.2⟩

/-- Arts. 5(3) and 9(1): Method D for any registrant is at most EUR 100 000. -/
theorem registrant_methodD (s : SmallIssuer) (h : s.eligible = true) :
    methodD s.avgOutstanding ≤ eur 100000 := by
  have := methodD_mono (eligible_le_ceiling s h)
  have e : methodD art9Ceiling = eur 100000 := by decide
  omega

/-- Arts. 2(4) and 9(1)(a): if every end-of-day total in the window is within the limit, so is
    the average. -/
theorem daily_within_limit (daily : List Nat) (lim : Nat) (h : ∀ x ∈ daily, x ≤ lim) :
    averageOutstanding daily ≤ lim :=
  averageOutstanding_le lim daily h

/-- Art. 9(6): last day to seek authorisation once the conditions of Art. 9(1), (2) and (4)
    are no longer met, 30 calendar days (Regulation 1182/71). -/
def seekAuthorisationDeadline (hol : List Date) (lapsed : Date) : Nat :=
  periodEnd hol lapsed (.days 30)

/-- Art. 9(6): the deadline is at least 30 days after the conditions lapse. -/
theorem seekAuthorisation_ge (hol : List Date) (lapsed : Date) :
    lapsed.toDays + 30 ≤ seekAuthorisationDeadline hol lapsed :=
  lastDay_le_periodEnd hol lapsed (.days 30)

/-- Art. 9(6): a registrant that has not sought authorisation by the deadline is prohibited from
    issuing (`day` is the current day number). -/
def art9ProhibitedFromIssuing (hol : List Date) (lapsed : Date) (applied : Option Nat)
    (day : Nat) : Bool :=
  decide (seekAuthorisationDeadline hol lapsed < day) &&
    match applied with
    | some a => decide (seekAuthorisationDeadline hol lapsed < a)
    | none => true

/-! ## Issuance and redeemability (Art. 11) -/

/-- Art. 11(1): electronic money is issued at par value on receipt of funds. -/
def issueAtPar (funds : Nat) : Nat := funds

/-- Art. 11: the contract between issuer and holder. -/
structure Contract where
  /-- Art. 11(4)(b): the termination date provided for by the contract, if any. -/
  agreedEnd : Option Date
  /-- Date on which the contract was terminated, if it was. -/
  terminatedOn : Option Date
  /-- Art. 11(4)(b): the holder terminated the contract. -/
  terminatedByHolder : Bool
  /-- Art. 11(3) and (4): the redemption fee is stated clearly and prominently in the contract. -/
  feeStated : Bool
  /-- Art. 11(6)(b): the institution has other business (Art. 6(1)(e)) and the share of funds
      to be used as electronic money is unknown in advance. -/
  mixedFunds : Bool
  /-- Art. 11(7): the holder is a person other than a consumer who accepts electronic money. -/
  nonConsumerAcceptor : Bool
  deriving DecidableEq, Repr

/-- Art. 11(4)(c) and (6): one year after termination. -/
def oneYearAfter (t : Date) : Date := t.addMonths 12

/-- Art. 11(4)(a) and (5): redemption requested before the termination of the contract. -/
def Contract.beforeTermination (c : Contract) (r : Date) : Bool :=
  match c.terminatedOn with
  | none => true
  | some t => decide (r < t)

/-- Art. 11(6): redemption requested on or up to one year after termination. -/
def Contract.withinYear (c : Contract) (r : Date) : Bool :=
  match c.terminatedOn with
  | none => false
  | some t => decide (t ≤ r) && decide (r ≤ oneYearAfter t)

/-- Art. 11(4)(c): redemption requested more than one year after termination. -/
def Contract.moreThanYear (c : Contract) (r : Date) : Bool :=
  match c.terminatedOn with
  | none => false
  | some t => decide (oneYearAfter t < r)

/-- Art. 11(4)(b): the holder terminated a fixed-term contract before its termination date. -/
def Contract.earlyTermination (c : Contract) : Bool :=
  match c.agreedEnd, c.terminatedOn with
  | some e, some t => c.terminatedByHolder && decide (t < e)
  | _, _ => false

/-- Art. 11(4): a redemption fee may be charged (stated in the contract and one of cases (a) to
    (c)); Art. 11(7): for a non-consumer acceptor the contract governs, so paragraph 4 does not
    restrict the fee. -/
def Contract.feeAllowed (c : Contract) (r : Date) : Bool :=
  c.nonConsumerAcceptor ||
    (c.feeStated && (c.beforeTermination r || c.earlyTermination || c.moreThanYear r))

/-- Art. 11(4) last subparagraph: the fee charged is lawful (allowed, not above the actual costs,
    proportionate); Art. 11(7): for a non-consumer acceptor, as agreed (taken as lawful). -/
def Contract.feeLawful (c : Contract) (r : Date) (fee actualCost : Nat) (proportionate : Bool) :
    Bool :=
  c.nonConsumerAcceptor || fee == 0 ||
    (c.feeAllowed r && decide (fee ≤ actualCost) && proportionate)

/-- Art. 11(2) and (4): the amount paid to the holder for value `value` at par, net of a lawful
    fee (no fee is deducted otherwise). -/
def Contract.payout (c : Contract) (r : Date) (value fee actualCost : Nat) (proportionate : Bool) :
    Nat :=
  if c.feeLawful r fee actualCost proportionate then value - fee else value

/-- Arts. 11(5) and (6): what the holder may have redeemed. -/
inductive RedemptionScope where
  /-- Art. 11(5): in whole or in part. -/
  | wholeOrPart
  /-- Art. 11(6)(a): the total monetary value held. -/
  | totalValue
  /-- Art. 11(6)(b): all funds requested. -/
  | allFundsRequested
  /-- Art. 11(2) only (more than one year after termination). -/
  | atPar
  /-- Art. 11(7): as agreed in the contract (non-consumer acceptor). -/
  | contractual
  deriving DecidableEq, Repr

/-- Arts. 11(5) to (7): the scope of the redemption requested on `r`. -/
def Contract.scope (c : Contract) (r : Date) : RedemptionScope :=
  if c.nonConsumerAcceptor then .contractual
  else if c.beforeTermination r then .wholeOrPart
  else if c.withinYear r then (if c.mixedFunds then .allFundsRequested else .totalValue)
  else .atPar

/-- Art. 11(4): no fee unless stated in the contract (holder other than a non-consumer
    acceptor, Art. 11(7)). -/
theorem no_fee_unless_stated (c : Contract) (r : Date) (hn : c.nonConsumerAcceptor = false)
    (h : c.feeStated = false) : c.feeAllowed r = false := by
  simp [Contract.feeAllowed, h, hn]

/-- Art. 11(4): no fee on or up to one year after termination, unless the holder terminated a
    fixed-term contract early (case (b)). -/
theorem no_fee_within_year (c : Contract) (r t : Date) (hn : c.nonConsumerAcceptor = false)
    (ht : c.terminatedOn = some t)
    (h1 : t ≤ r) (h2 : r ≤ oneYearAfter t) (he : c.earlyTermination = false) :
    c.feeAllowed r = false := by
  have n1 : ¬ r < t := fun h => absurd (Nat.lt_of_lt_of_le h h1) (Nat.lt_irrefl _)
  have n2 : ¬ oneYearAfter t < r := fun h => absurd (Nat.lt_of_lt_of_le h h2) (Nat.lt_irrefl _)
  simp [Contract.feeAllowed, Contract.beforeTermination, Contract.moreThanYear, ht, he, n1, n2, hn]

/-- Art. 11(4) and (6): the "on or up to one year" window and case (c) are disjoint. -/
theorem withinYear_not_moreThanYear (c : Contract) (r : Date) :
    !(c.withinYear r && c.moreThanYear r) = true := by
  unfold Contract.withinYear Contract.moreThanYear
  cases c.terminatedOn with
  | none => rfl
  | some t =>
    by_cases h : oneYearAfter t < r
    · have : ¬ r ≤ oneYearAfter t := fun h' => absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
      simp [this]
    · simp [h]

/-- Art. 11(2): when no fee is allowed, redemption is at par value whatever fee is claimed. -/
theorem payout_at_par (c : Contract) (r : Date) (value fee actualCost : Nat) (p : Bool)
    (h : c.feeAllowed r = false) : c.payout r value fee actualCost p = value := by
  have hn : c.nonConsumerAcceptor = false := by
    cases hc : c.nonConsumerAcceptor
    · rfl
    · simp [Contract.feeAllowed, hc] at h
  unfold Contract.payout Contract.feeLawful
  by_cases hf : fee = 0
  · subst hf; simp
  · have : (fee == 0) = false := by simpa using hf
    simp [hn, this, h]

/-- Art. 11(4): the fee deducted never exceeds the actual costs (holder other than a
    non-consumer acceptor, Art. 11(7)). -/
theorem payout_ge (c : Contract) (r : Date) (value fee actualCost : Nat) (p : Bool)
    (hn : c.nonConsumerAcceptor = false) :
    value - actualCost ≤ c.payout r value fee actualCost p := by
  unfold Contract.payout Contract.feeLawful
  rw [hn, Bool.false_or]
  by_cases hf : fee = 0
  · subst hf; simp
  · by_cases hc : fee ≤ actualCost
    · split <;> omega
    · have : (fee == 0) = false := by simpa using hf
      simp [this, hc]

/-! ## Prohibition of interest (Art. 12) -/

/-- Art. 12: a benefit granted to the holder. -/
inductive Benefit where
  /-- Interest. -/
  | interest
  /-- Any other benefit; the flag says whether it is related to the length of time during which
      the electronic money is held. -/
  | other (timeRelated : Bool)
  deriving DecidableEq, Repr

/-- Art. 12: the benefit is permitted. -/
def Benefit.permitted : Benefit → Bool
  | .interest => false
  | .other timeRelated => !timeRelated

/-- Art. 12: interest is never permitted. -/
theorem interest_prohibited : Benefit.permitted .interest = false := rfl

/-- Art. 24 of 32009L0110: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art24Addressees : List String := ["Member States"]

end EuLaw.Finance.EMoney

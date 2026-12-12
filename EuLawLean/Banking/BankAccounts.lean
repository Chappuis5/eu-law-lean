import EuLawLean.Time.Calendar
import EuLawLean.Company.Accounting

/-!
# Directive 86/635/EEC: annual accounts and consolidated accounts of banks

Council Directive 86/635/EEC of 8 December 1986 on the annual accounts and consolidated accounts
of banks and other financial institutions, OJ L 372, 31.12.1986, p. 1,
ELI <http://data.europa.eu/eli/dir/1986/635/oj>, retrieved from CELLAR (CELEX 31986L0635) on
11 December 2026.

## Version and amendments

Consolidated version 01986L0635-20060905. CELLAR records three amending acts, all dated before
that version and therefore consolidated in it: Directive 2001/65/EC (M1), Directive 2003/51/EC
(M2) and Directive 2006/46/EC (M3). The markers of the consolidated text show: M2 for Art. 1(1)
and (2), the introductory words of Art. 4, the title "Provisions" of Liabilities item 6,
Art. 4a, the second paragraph of Art. 26 and the deletion of Art. 43(2)(f); M3 for the list of
Directive 78/660/EEC articles in the first sentence of Art. 1(1). No M1 marker remains.
Pending proposals were not checked against their text; none is modelled.

## The Accounting Directive

The Directive applies Directives 78/660/EEC and 83/349/EEC, which Directive 2013/34/EU repealed.
Under Art. 52 of Directive 2013/34/EU (original text, CELEX 32013L0034, read on CELLAR on
11 December 2026) references to the repealed Directives "shall be construed as references to
this Directive" and read with the correlation table in its Annex VII. Annex VII maps Art. 6 of
Directive 83/349 to Art. 23(2), Art. 7(1) and (2) to Art. 23(3) and (4), Section 7a
(Arts. 42a to 42f of 78/660) to Art. 8, except Art. 42d (Art. 16(1)(c)), and Art. 39(1)(b) of
78/660 to Art. 12(7). Art. 2(1)(b)
of Directive 2013/34 (original text) makes credit institutions within its Art. 1 public-interest
entities. This module reuses `EuLaw.Company.Accounting` for those points.

## Checked figures and rules

* Art. 1(1): the listed articles of Directive 78/660/EEC apply; Arts. 35(3), 36, 37 and 39(1) to
  (4) do not apply to items valued at fair value (Section 7a). Art. 1(2): references to the
  78/660 layouts are read as references to Arts. 4 and 4a and Arts. 26 to 28.
* Art. 2(1): credit institutions (Directive 77/780/EEC, Art. 1 first indent) that are companies or
  firms (second paragraph of Art. 58 of the Treaty), and financial institutions with a 78/660
  legal form left out of 78/660 by its Art. 1(2). Art. 2(2): Member States need not apply the
  Directive to (a) the institutions listed in Art. 2(2) of 77/780, (b) institutions affiliated to
  a central body (the whole must then be covered by consolidated accounts), (c) the named Greek,
  Irish and United Kingdom institutions. Art. 2(4): derogations for legal form or specialised
  business, which may adapt the layouts but not reduce the information.
* Art. 3: combination of items only for sub-items with lower-case letters, under national rules.
* Art. 4: the balance sheet layout, 16 assets items, 14 liabilities items, 2 off-balance sheet
  items; Liabilities item 8 is "Subordinated liabilities". Art. 4a: presentation by nature and
  liquidity if the information is at least equivalent.
* Arts. 5 to 7: separate sub-items for claims on and liabilities to affiliated undertakings and
  participating interests (Assets items 2 to 5, Liabilities items 1, 2, 3 and 8), subordinated
  assets; disclosure in the notes may be permitted.
* Arts. 8 to 10: pledged assets, syndicated loans, trust funds.
* Art. 11: "repayable on demand": without notice, or 24 hours or one working day.
* Art. 12: genuine sale and repurchase (transferee must return) and sale with an option to
  repurchase (transferee entitled to return); the treatment of each; exclusions in 12(6).
* Arts. 13 to 25: contents of the items (classification of claims and debts; Art. 21:
  contractually subordinated liabilities go to Liabilities item 8).
* Art. 26: one or both P&L layouts; statement of performance if at least equivalent.
* Art. 27: vertical layout, 23 items. Art. 28: horizontal layout, charges A 1 to 15 and income
  B 1 to 11.
* Arts. 29 to 34: contents of the P&L items; set-off options in 33(3) and 34(2).
* Art. 35: Assets items 9 and 10 always fixed assets; financial fixed assets; premium and
  discount on debt securities held as financial fixed assets.
* Art. 36: disclosure of the excess of market value over purchase price; 36(2) market value.
* Art. 37(2)(a): hidden reserve on Assets items 3 and 4 and on the item 5 and 6 securities that
  are neither financial fixed assets nor in a trading portfolio, at most 4 % of their total after
  Art. 39 of 78/660; 37(2)(b) maintained until the institution adjusts it; 37(2)(c) Art. 36(1)
  does not apply.
* Art. 38: Liabilities item 6A "Fund for general banking risks": Member States using the Art. 37
  option must permit it, the others may; the net movement is shown separately in the P&L.
* Art. 39: currency translation at the spot rate of the balance sheet date, with the options.
* Art. 40: notes: each subordinated borrowing exceeding 10 % of the total subordinated
  liabilities; remaining maturity bands (3 months, 1 year, 5 years); geographical markets
  (vertical items 1, 3, 4, 6, 7 or horizontal B 1, B 2, B 3, B 4, B 7); loans to members of
  bodies as a total per category.
* Art. 41: further notes (a) to (h).
* Arts. 42 and 43: consolidated accounts under Directive 83/349 (now Directive 2013/34), also for
  financial holding parents unless the Member State uses Art. 5 of 83/349; Arts. 4, 6, 15 and 40
  of 83/349 do not apply; additional conditions for the Art. 7 exemption; "turnover" replaced by
  the sum of items 1, 3, 4, 6 and 7.
* Art. 44: publication, also in every Member State with a branch; copies at no more than the
  administrative cost.
* Art. 45: audit of public savings banks by their supervisory body.
* Art. 47: transposition by 31 December 1990; first application may be deferred to financial
  years beginning on 1 January 1993 or during 1993. Art. 48: review five years after that date.

## Observations on the text

* Art. 2 has paragraphs 1, 2 and 4 only in the consolidated text (no deletion marker); the
  paragraph is cited as printed.
* The heading of Art. 34 cites "Article 28, items A 8 and B 5", but B 5 is the value
  re-adjustment on loans (the item cited by Art. 33); the securities re-adjustment is B 6.
  `art34Heading` transcribes the heading and `art34_heading_mismatch` proves the mismatch.
* Art. 27, item 22 reads "preceeding"; `PL.title` uses the spelling of Art. 28, A 14
  ("preceding").
* Item 6A is not in the Art. 4 layout itself; it exists only through Art. 38(1).
* The C-671/13 judgment (25 June 2015) quotes Art. 20(1) (para. 3) and refers to it (para. 37);
  its operative part interprets Directives 94/19/EC and 97/9/EC, not this Directive.

## Assumptions

* Art. 11: an agreed maturity or notice shorter than 24 hours also counts as repayable on demand.
* Art. 10(1): funds administered for third parties without legal title are not shown.
* Art. 21 prevails over Art. 20: a subordinated liability is in item 8 even if evidenced by a
  certificate ("whether or not evidenced by certificates").
* Arts. 13 to 17: the classification takes Boolean facts (counterparty, security, eligibility for
  central bank refinancing); Art. 14(2) bills are placed in item 2(b) (the national option to show
  them under items 3 and 4 is not modelled).
* Art. 35(2): "securities" intended for continuing use are those in Assets items 5 and 6.
* Art. 37(2)(a): amounts are taken after Art. 39 of 78/660 and exclude items valued at fair value
  (Art. 1(1) second sentence); the 4 % cap is tested on each balance sheet date.
* Arts. 40(5) and 43(2)(c): a net loss on financial operations counts as zero in the sum of items
  1, 3, 4, 6 and 7 (in the horizontal layout the loss is item A 3, not B 4).
* Art. 2(4): the notification deadline is six months after 31 December 1993 (end of the calendar
  year 1993 of Art. 47(2)).
* Public-interest entity status under Directive 2013/34 is an input: its Art. 2(1)(b) reaches only
  undertakings within its Art. 1, while Art. 2(1)(a) of this Directive also covers other firms.
* Annex VII of Directive 2013/34 gives no successor (an empty cell) for Art. 40(2) of 78/660 and Arts. 5 and
  15 of 83/349; no successor is assumed.

Amounts are in cents.
-/

namespace EuLaw.Banking.BankAccounts

open EuLaw.Time

/-! ## Art. 1: the Fourth Directive and fair value -/

/-- Art. 1(1) second sentence: the valuation rules of this Directive set aside for items valued at
fair value under Section 7a of Directive 78/660/EEC (now Art. 8 of Directive 2013/34). -/
inductive ValuationRule where
  /-- Art. 35(3): debt securities held as financial fixed assets. -/
  | art35_3
  /-- Art. 36: transferable securities not held as financial fixed assets. -/
  | art36
  /-- Art. 37: hidden reserve. -/
  | art37
  /-- Art. 39(1) to (4): currency translation. -/
  | art39_1to4
  /-- Any other rule of the Directive. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(1) second sentence: whether a valuation rule applies to an item. -/
def valuationRuleApplies (r : ValuationRule) (fairValued : Bool) : Bool :=
  !fairValued || r == .other

/-- Art. 1(1): the four rules never apply to fair-valued items. -/
theorem fairValue_excludes (r : ValuationRule) (h : r ≠ .other) :
    valuationRuleApplies r true = false := by
  cases r <;> simp_all [valuationRuleApplies]

/-- Art. 1(2): the references to the layouts of Directive 78/660/EEC. -/
inductive FourthDirectiveRef where
  /-- Arts. 9, 10 and 10a of 78/660 (balance sheet). -/
  | balanceSheet
  /-- Arts. 22 to 26 of 78/660 (profit and loss account). -/
  | profitAndLoss
  deriving DecidableEq, Repr

/-- Art. 1(2): the articles of this Directive read in place of the 78/660 layouts. -/
def redirectedTo : FourthDirectiveRef → List String
  | .balanceSheet => ["4", "4a"]
  | .profitAndLoss => ["26", "27", "28"]

/-! ## Art. 2: scope -/

/-- Art. 2(2)(c): the institutions named in the Directive. -/
inductive NamedInstitution where
  /-- Greece: ETEBA (National Investment Bank for Industrial Development). -/
  | etebaGR
  /-- Greece: Investment Bank. -/
  | investmentBankGR
  /-- Ireland: Industrial and Provident Societies. -/
  | industrialProvidentIE
  /-- United Kingdom: Friendly Societies. -/
  | friendlySocietyUK
  /-- United Kingdom: Industrial and Provident Societies. -/
  | industrialProvidentUK
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2): the facts deciding whether an institution is covered. -/
structure Institution where
  /-- Art. 2(1)(a): credit institution within the first indent of Art. 1 of Directive 77/780. -/
  creditInstitution : Bool
  /-- Art. 2(1)(a): company or firm within the second paragraph of Art. 58 of the Treaty. -/
  companyOrFirm : Bool
  /-- Art. 2(1)(b): one of the legal forms of Art. 1(1) of Directive 78/660/EEC. -/
  fourthDirectiveForm : Bool
  /-- Art. 2(1)(b): financial institution not subject to 78/660 under its Art. 1(2). -/
  financialInstitutionOutside78_660 : Bool
  /-- Art. 2(2)(a): listed in Art. 2(2) of Directive 77/780/EEC. -/
  listed77_780 : Bool
  /-- Art. 2(2)(b): affiliated to a central body in the same Member State. -/
  affiliatedToCentralBody : Bool
  /-- Art. 2(2)(c): one of the named institutions. -/
  named : Option NamedInstitution
  deriving DecidableEq, Repr

/-- Art. 2(1): the institutions to which the coordination measures apply. -/
def withinArt2_1 (i : Institution) : Bool :=
  (i.creditInstitution && i.companyOrFirm) ||
    (i.fourthDirectiveForm && i.financialInstitutionOutside78_660)

/-- Art. 2(2): the exclusions a Member State has chosen ("need not apply"). -/
structure Exclusions where
  /-- Art. 2(2)(a). -/
  listed : Bool
  /-- Art. 2(2)(b). -/
  affiliated : Bool
  /-- Art. 2(2)(c). -/
  named : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2): whether an institution falls under an exclusion chosen by the Member State. -/
def excluded (e : Exclusions) (i : Institution) : Bool :=
  (e.listed && i.listed77_780) || (e.affiliated && i.affiliatedToCentralBody) ||
    (e.named && i.named.isSome)

/-- Art. 2(1) and (2): whether the Directive applies to the institution. -/
def applies (e : Exclusions) (i : Institution) : Bool :=
  withinArt2_1 i && !excluded e i

/-- Art. 2(2)(b): the exclusion of affiliated institutions is lawful only if the whole formed by
the central body and its affiliates has consolidated accounts drawn up, audited and published
under this Directive. -/
def affiliatedExclusionLawful (e : Exclusions) (wholeConsolidated : Bool) : Bool :=
  !e.affiliated || wholeConsolidated

/-- Art. 2(2): one set of exclusions is contained in another. -/
def Exclusions.le (a b : Exclusions) : Bool :=
  (!a.listed || b.listed) && (!a.affiliated || b.affiliated) && (!a.named || b.named)

/-- Art. 2(1): the Directive never applies outside Art. 2(1). -/
theorem applies_within (e : Exclusions) (i : Institution) (h : applies e i = true) :
    withinArt2_1 i = true := by
  simp only [applies, Bool.and_eq_true] at h
  exact h.1

/-- Art. 2(2): without exclusions the Directive applies to all of Art. 2(1). -/
theorem applies_no_exclusions (i : Institution) :
    applies ⟨false, false, false⟩ i = withinArt2_1 i := by
  simp [applies, excluded]

/-- Art. 2(2): more exclusions never bring an institution into scope. -/
theorem applies_anti (a b : Exclusions) (h : a.le b = true) (i : Institution)
    (hb : applies b i = true) : applies a i = true := by
  rcases a with ⟨l1, f1, n1⟩
  rcases b with ⟨l2, f2, n2⟩
  cases l1 <;> cases l2 <;> cases f1 <;> cases f2 <;> cases n1 <;> cases n2 <;>
    simp_all [Exclusions.le, applies, excluded]

/-- Art. 2(4): a national derogation for an institution of another legal form or a specialised
institution. -/
structure NationalDerogation where
  /-- Art. 2(4)(a): a credit institution that is not of a 78/660 company type. -/
  otherLegalForm : Bool
  /-- Art. 2(4)(b): a specialised credit institution. -/
  specialised : Bool
  /-- Art. 2(4)(a), (b): necessary because of the legal form or of the special business. -/
  necessary : Bool
  /-- Art. 2(4) second subparagraph: only adaptations of layout, nomenclature, terminology and
  content of items. -/
  adaptationsOnly : Bool
  /-- Art. 2(4) second subparagraph: less information than other institutions. -/
  lessInformation : Bool
  deriving DecidableEq, Repr

/-- Art. 2(4): whether a national derogation is permitted. -/
def NationalDerogation.permitted (d : NationalDerogation) : Bool :=
  (d.otherLegalForm || d.specialised) && d.necessary && d.adaptationsOnly && !d.lessInformation

/-- Art. 2(4): a derogation can never reduce the information given. -/
theorem derogation_no_less_information (d : NationalDerogation) (h : d.lessInformation = true) :
    d.permitted = false := by
  simp [NationalDerogation.permitted, h]

/-- Art. 2(4) third subparagraph read with Art. 47(2): notification of the institutions within
six months of the end of 1993. -/
def derogationNotificationDeadline : Date := (⟨1993, 12, 31⟩ : Date).addMonths 6

/-! ### Directive 2013/34: credit institutions as public-interest entities -/

/-- Directive 2013/34, Arts. 2(1)(b) and 40 (via `Company.Accounting.category`): a credit
institution that is a public-interest entity is treated as large whatever its figures. -/
theorem pie_bank_large (s : EuLaw.Company.Accounting.Size) :
    EuLaw.Company.Accounting.category true s = .large := by
  simp [EuLaw.Company.Accounting.category]

/-- Directive 2013/34, Art. 40: no simplification for a credit institution that is a
public-interest entity (`Company.Accounting.pie_no_derogation`). -/
theorem pie_bank_no_derogation (s : EuLaw.Company.Accounting.Size) (ih : Bool)
    (d : EuLaw.Company.Accounting.Derogation) :
    EuLaw.Company.Accounting.derogationAvailable s true ih d = false :=
  EuLaw.Company.Accounting.pie_no_derogation s ih d

/-- Directive 2013/34, Art. 34(1): a credit institution that is a public-interest entity is
always audited. -/
theorem pie_bank_audited (s : EuLaw.Company.Accounting.Size) :
    EuLaw.Company.Accounting.auditRequired s true = true := by
  simp [EuLaw.Company.Accounting.auditRequired]

/-! ## Art. 4: balance sheet layout -/

/-- Art. 4: the assets items. -/
inductive Asset where
  | cash
  | treasuryBills
  | loansToCreditInstitutions
  | loansToCustomers
  | debtSecurities
  | shares
  | participatingInterests
  | sharesInAffiliates
  | intangibleAssets
  | tangibleAssets
  | subscribedCapitalUnpaid
  | ownShares
  | otherAssets
  | capitalCalledNotPaid
  | prepayments
  | lossForYear
  deriving DecidableEq, Repr

/-- Art. 4: the number of each assets item. -/
def Asset.number : Asset → Nat
  | .cash => 1
  | .treasuryBills => 2
  | .loansToCreditInstitutions => 3
  | .loansToCustomers => 4
  | .debtSecurities => 5
  | .shares => 6
  | .participatingInterests => 7
  | .sharesInAffiliates => 8
  | .intangibleAssets => 9
  | .tangibleAssets => 10
  | .subscribedCapitalUnpaid => 11
  | .ownShares => 12
  | .otherAssets => 13
  | .capitalCalledNotPaid => 14
  | .prepayments => 15
  | .lossForYear => 16

/-- Art. 4: the title of each assets item. -/
def Asset.title : Asset → String
  | .cash => "Cash in hand, balances with central banks and post office banks"
  | .treasuryBills => "Treasury bills and other bills eligible for refinancing with central banks"
  | .loansToCreditInstitutions => "Loans and advances to credit institutions"
  | .loansToCustomers => "Loans and advances to customers"
  | .debtSecurities => "Debt securities including fixed-income securities"
  | .shares => "Shares and other variable-yield securities"
  | .participatingInterests => "Participating interests"
  | .sharesInAffiliates => "Shares in affiliated undertakings"
  | .intangibleAssets => "Intangible assets"
  | .tangibleAssets => "Tangible assets"
  | .subscribedCapitalUnpaid => "Subscribed capital unpaid"
  | .ownShares => "Own shares"
  | .otherAssets => "Other assets"
  | .capitalCalledNotPaid => "Subscribed capital called but not paid"
  | .prepayments => "Prepayments and accrued income"
  | .lossForYear => "Loss for the financial year"

/-- Art. 4: the sub-items with lower-case letters of the assets items. -/
def Asset.subItems : Asset → List String
  | .treasuryBills => ["(a) Treasury bills and similar securities",
      "(b) Other bills eligible for refinancing with central banks"]
  | .loansToCreditInstitutions => ["(a) repayable on demand", "(b) other loans and advances"]
  | .debtSecurities => ["(a) issued by public bodies", "(b) issued by other borrowers"]
  | _ => []

/-- Art. 4: the assets side in layout order. -/
def assets : List Asset :=
  [.cash, .treasuryBills, .loansToCreditInstitutions, .loansToCustomers, .debtSecurities, .shares,
    .participatingInterests, .sharesInAffiliates, .intangibleAssets, .tangibleAssets,
    .subscribedCapitalUnpaid, .ownShares, .otherAssets, .capitalCalledNotPaid, .prepayments,
    .lossForYear]

/-- Art. 4: the assets items are numbered consecutively from 1 to 16. -/
theorem assets_numbered : assets.map Asset.number = List.range' 1 16 := by decide

/-- Art. 4: the liabilities items, with item 6A of Art. 38. -/
inductive Liability where
  | owedToCreditInstitutions
  | owedToCustomers
  | debtsEvidencedByCertificates
  | otherLiabilities
  | accruals
  | provisions
  /-- Art. 38(1): Liabilities item 6A. -/
  | fundForGeneralBankingRisks
  | profitForYear
  | subordinated
  | subscribedCapital
  | sharePremium
  | reserves
  | revaluationReserve
  | profitOrLossBroughtForward
  | profitOrLossForYear
  deriving DecidableEq, Repr

/-- Art. 4 and Art. 38(1): the number of each liabilities item (6 for item 6A). -/
def Liability.number : Liability → Nat
  | .owedToCreditInstitutions => 1
  | .owedToCustomers => 2
  | .debtsEvidencedByCertificates => 3
  | .otherLiabilities => 4
  | .accruals => 5
  | .provisions => 6
  | .fundForGeneralBankingRisks => 6
  | .profitForYear => 7
  | .subordinated => 8
  | .subscribedCapital => 9
  | .sharePremium => 10
  | .reserves => 11
  | .revaluationReserve => 12
  | .profitOrLossBroughtForward => 13
  | .profitOrLossForYear => 14

/-- Art. 4 and Art. 38(1): the label of each liabilities item. -/
def Liability.label (l : Liability) : String :=
  if l == .fundForGeneralBankingRisks then "6A" else toString l.number

/-- Art. 4 and Art. 38(1): the title of each liabilities item. -/
def Liability.title : Liability → String
  | .owedToCreditInstitutions => "Amounts owed to credit institutions"
  | .owedToCustomers => "Amounts owed to customers"
  | .debtsEvidencedByCertificates => "Debts evidenced by certificates"
  | .otherLiabilities => "Other liabilities"
  | .accruals => "Accruals and deferred income"
  | .provisions => "Provisions"
  | .fundForGeneralBankingRisks => "Fund for general banking risks"
  | .profitForYear => "Profit for the financial year"
  | .subordinated => "Subordinated liabilities"
  | .subscribedCapital => "Subscribed capital"
  | .sharePremium => "Share premium account"
  | .reserves => "Reserves"
  | .revaluationReserve => "Revaluation reserve"
  | .profitOrLossBroughtForward => "Profit or loss brought forward"
  | .profitOrLossForYear => "Profit or loss for the financial year"

/-- Art. 4: the lettered sub-items of the liabilities items (Art. 40(3)(a) cites 1(b), 2(a),
2(b)(bb) and 3(b)). -/
def Liability.subItems : Liability → List String
  | .owedToCreditInstitutions => ["(a) repayable on demand",
      "(b) with agreed maturity dates or periods of notice"]
  | .owedToCustomers => ["(a) savings deposits", "(b) other debts", "(ba) repayable on demand",
      "(bb) with agreed maturity dates or periods of notice"]
  | .debtsEvidencedByCertificates => ["(a) debt securities in issue", "(b) others"]
  | .provisions => ["(a) provisions for pensions and similar obligations",
      "(b) provisions for taxation", "(c) other provisions"]
  | _ => []

/-- Art. 4: the liabilities side in layout order; Art. 38(1): item 6A is inserted after item 6
where it is introduced. -/
def liabilities (withFund : Bool) : List Liability :=
  [.owedToCreditInstitutions, .owedToCustomers, .debtsEvidencedByCertificates, .otherLiabilities,
    .accruals, .provisions] ++ (if withFund then [.fundForGeneralBankingRisks] else []) ++
  [.profitForYear, .subordinated, .subscribedCapital, .sharePremium, .reserves,
    .revaluationReserve, .profitOrLossBroughtForward, .profitOrLossForYear]

/-- Art. 4: without item 6A the liabilities items are numbered consecutively from 1 to 14. -/
theorem liabilities_numbered : (liabilities false).map Liability.number = List.range' 1 14 := by
  decide

/-- Art. 38(1): with item 6A there are 15 items, item 6A comes right after item 6, and the
numbering is otherwise unchanged. -/
theorem liabilities_with_fund :
    (liabilities true).length = 15 ∧
    (liabilities true)[5]? = some .provisions ∧
    (liabilities true)[6]? = some .fundForGeneralBankingRisks ∧
    (liabilities true).erase .fundForGeneralBankingRisks = liabilities false := by
  decide

/-- Art. 4 and Art. 21: subordinated liabilities are a separate item, item 8, present exactly
once whether or not item 6A is introduced. -/
theorem subordinated_separate (w : Bool) :
    Liability.subordinated.number = 8 ∧ (liabilities w).count .subordinated = 1 := by
  cases w <;> decide

/-- Art. 4: the off-balance sheet items. -/
inductive OffBalance where
  /-- Item 1: contingent liabilities (acceptances and endorsements; guarantees and assets pledged
  as collateral security shown separately). -/
  | contingentLiabilities
  /-- Item 2: commitments (commitments arising out of sale and repurchase transactions shown
  separately). -/
  | commitments
  deriving DecidableEq, Repr

/-- Art. 4: the number of each off-balance sheet item. -/
def OffBalance.number : OffBalance → Nat
  | .contingentLiabilities => 1
  | .commitments => 2

/-- Art. 4: where the result for the year is shown (national law chooses between Assets item 16
and Liabilities item 7, or Liabilities item 14). -/
inductive ResultPresentation where
  /-- Loss in Assets item 16, profit in Liabilities item 7. -/
  | separate
  /-- Both in Liabilities item 14. -/
  | combined
  deriving DecidableEq, Repr

/-- Art. 4, Assets item 16 and Liabilities items 7 and 14: the item showing the result. -/
def resultItem (p : ResultPresentation) (profit : Bool) : Asset ⊕ Liability :=
  match p, profit with
  | .combined, _ => .inr .profitOrLossForYear
  | .separate, true => .inr .profitForYear
  | .separate, false => .inl .lossForYear

/-- Art. 4: the result is in exactly one of Assets item 16, Liabilities item 7 or 14. -/
theorem resultItem_cases (p : ResultPresentation) (b : Bool) :
    resultItem p b = .inl .lossForYear ∨ resultItem p b = .inr .profitForYear ∨
      resultItem p b = .inr .profitOrLossForYear := by
  cases p <;> cases b <;> simp [resultItem]

/-- Art. 4a: the balance sheet presentations. -/
inductive Presentation where
  /-- Art. 4 layout. -/
  | layout
  /-- Art. 4a: by nature and in order of relative liquidity. -/
  | byLiquidity
  deriving DecidableEq, Repr

/-- Art. 4 and Art. 4a: whether a presentation may be used. -/
def presentationAllowed (msPermitsLiquidity : Bool) (equivalentInformation : Bool) :
    Presentation → Bool
  | .layout => true
  | .byLiquidity => msPermitsLiquidity && equivalentInformation

/-- Art. 3: the levels of the layouts. -/
inductive Level where
  | item
  | letteredSubItem
  | indent
  deriving DecidableEq, Repr

/-- Art. 3: items may be combined only at the level of sub-items with lower-case letters and
only under national rules. -/
def mayCombine (l : Level) (nationalRules : Bool) : Bool :=
  l == .letteredSubItem && nationalRules

/-- Art. 3: items with an arabic number are never combined. -/
theorem no_combination_of_items (r : Bool) : mayCombine .item r = false := by
  simp [mayCombine]

/-! ## Arts. 5 to 7: affiliated undertakings and subordinated assets -/

/-- Art. 5: the assets items in which claims on affiliated undertakings and participating
interests are shown separately. -/
def art5Assets : List Asset :=
  [.treasuryBills, .loansToCreditInstitutions, .loansToCustomers, .debtSecurities]

/-- Art. 5: the liabilities items in which liabilities to affiliated undertakings and
participating interests are shown separately. -/
def art5Liabilities : List Liability :=
  [.owedToCreditInstitutions, .owedToCustomers, .debtsEvidencedByCertificates, .subordinated]

/-- Art. 5: the items cited exist and are Assets items 2 to 5 and Liabilities items 1, 2, 3 and 8. -/
theorem art5_items :
    art5Assets.map Asset.number = [2, 3, 4, 5] ∧
    art5Liabilities.map Liability.number = [1, 2, 3, 8] := by decide

/-- Art. 6(2): an asset is subordinated if it is repaid only after the claims of other
creditors. -/
def subordinatedAsset (repaidAfterOtherCreditors : Bool) : Bool := repaidAfterOtherCreditors

/-- Art. 7: where the information of Arts. 5 and 6 is given. -/
def art5And6InNotes (msPermitsNotes institutionUsesNotes : Bool) : Bool :=
  msPermitsNotes && institutionUsesNotes

/-! ## Arts. 8 to 10: what goes on the balance sheet -/

/-- Arts. 8 and 10: the situations of an asset. -/
inductive Holding where
  /-- Owned and unencumbered. -/
  | own
  /-- Art. 8(1): owned and pledged or assigned as security. -/
  | ownPledged
  /-- Art. 8(2): received as security in the form of cash held by the institution. -/
  | collateralCash
  /-- Art. 8(2): received as security, other form. -/
  | collateralOther
  /-- Art. 10(1): administered in its own name for third parties, with legal title. -/
  | trustWithTitle
  /-- Art. 10(1): administered for third parties, without legal title. -/
  | trustWithoutTitle
  /-- Art. 10(2): acquired in the name and on behalf of third parties. -/
  | forThirdParties
  deriving DecidableEq, Repr

/-- Arts. 8 and 10: whether the asset is shown in the balance sheet. `offBalanceTrust`: the
Member State permits trust funds off the balance sheet and special rules exclude them from the
assets available for distribution in a winding up (Art. 10(1) third sentence). -/
def onBalanceSheet (offBalanceTrust : Bool) : Holding → Bool
  | .own | .ownPledged | .collateralCash => true
  | .collateralOther => false
  | .trustWithTitle => !offBalanceTrust
  | .trustWithoutTitle | .forThirdParties => false

/-- Art. 8(1): pledging an asset does not take it off the balance sheet. -/
theorem pledged_stays (o : Bool) : onBalanceSheet o .ownPledged = onBalanceSheet o .own := rfl

/-- Art. 9(2): the guarantee given beyond the funded part of a syndicated loan, shown as a
contingent liability (Off-balance sheet item 1, second indent). Art. 9(1): only the funded part
is shown as a loan. -/
def syndicateContingent (funded guaranteed : Nat) : Nat := guaranteed - funded

/-- Art. 9: the funded part and the excess guarantee together cover the whole guarantee. -/
theorem syndicate_covers (funded guaranteed : Nat) :
    guaranteed ≤ funded + syndicateContingent funded guaranteed := by
  unfold syndicateContingent; omega

/-- Art. 9(2): no contingent liability where the guarantee does not exceed the funded part. -/
theorem syndicate_no_excess {funded guaranteed : Nat} (h : guaranteed ≤ funded) :
    syndicateContingent funded guaranteed = 0 := by
  unfold syndicateContingent; omega

/-! ## Art. 11: repayable on demand -/

/-- Art. 11: amounts repayable on demand: withdrawable at any time without notice, or with an
agreed maturity or notice of 24 hours (or less) or of one working day. -/
def repayableOnDemand (withoutNotice : Bool) (agreedHours : Option Nat) (oneWorkingDay : Bool) :
    Bool :=
  withoutNotice || oneWorkingDay ||
    match agreedHours with
    | some h => decide (h ≤ 24)
    | none => false

/-- Art. 11: 25 hours is not repayable on demand. -/
theorem not_on_demand_25h : repayableOnDemand false (some 25) false = false := rfl

/-! ## Art. 12: sale and repurchase transactions -/

/-- Art. 12: the facts of a transfer of assets. -/
structure Transfer where
  /-- Art. 12(1): agreement that the same assets will be transferred back at a specified price. -/
  agreedTransferBack : Bool
  /-- Art. 12(2): the transferee undertakes to return the assets (otherwise, 12(3), it is merely
  entitled to). -/
  transfereeMustReturn : Bool
  /-- Art. 12(6): forward exchange transaction, option, or issue of debt securities with a
  commitment to repurchase before maturity. -/
  excludedType : Bool
  deriving DecidableEq, Repr

/-- Art. 12: the kinds of transaction. -/
inductive RepoKind where
  /-- Art. 12(2): genuine sale and repurchase. -/
  | genuine
  /-- Art. 12(3): sale with an option to repurchase. -/
  | optionToRepurchase
  /-- Not a sale and repurchase transaction (Art. 12(1), (6)). -/
  | notARepo
  deriving DecidableEq, Repr

/-- Art. 12(1) to (3), (6): classification. -/
def classifyRepo (t : Transfer) : RepoKind :=
  if t.excludedType || !t.agreedTransferBack then .notARepo
  else if t.transfereeMustReturn then .genuine else .optionToRepurchase

/-- Art. 12(4), (5): the transferor shows the assets only in a genuine repo. -/
def transferorShowsAssets (k : RepoKind) : Bool := k == .genuine

/-- Art. 12(4), (5): the transferee shows the assets only in a sale with an option. -/
def transfereeShowsAssets (k : RepoKind) : Bool := k == .optionToRepurchase

/-- Art. 12(4): in a genuine repo the transferor shows the purchase price as owed. -/
def transferorLiability (k : RepoKind) (price : Nat) : Nat := if k == .genuine then price else 0

/-- Art. 12(5): in a sale with an option the transferor enters the agreed repurchase price under
Off-balance sheet item 2. -/
def transferorCommitment (k : RepoKind) (repurchasePrice : Nat) : Nat :=
  if k == .optionToRepurchase then repurchasePrice else 0

/-- Art. 12(4), (5): in a sale and repurchase transaction exactly one party shows the assets. -/
theorem repo_one_balance_sheet (t : Transfer) (h : classifyRepo t ≠ .notARepo) :
    transferorShowsAssets (classifyRepo t) ≠ transfereeShowsAssets (classifyRepo t) := by
  revert h
  unfold classifyRepo
  cases t.excludedType <;> cases t.agreedTransferBack <;> cases t.transfereeMustReturn <;>
    decide

/-- Art. 12(6): an excluded type is never a sale and repurchase transaction. -/
theorem excluded_not_repo (t : Transfer) (h : t.excludedType = true) :
    classifyRepo t = .notARepo := by
  simp [classifyRepo, h]

/-! ## Arts. 13 to 25: contents of the balance sheet items -/

/-- Arts. 13 to 17: the facts of a debt claim held by the institution. -/
structure Claim where
  /-- Art. 13(2): balance with a central bank or post office bank of a country of establishment. -/
  homeCentralBankBalance : Bool
  /-- Art. 13(2): readily available at all times. -/
  readilyAvailable : Bool
  /-- Art. 15(2): the counterparty is a credit institution (listed institutions, central banks,
  official banking organisations, non-Community banks within the definition). -/
  onCreditInstitution : Bool
  /-- Arts. 15(1), 16, 17: represented by a negotiable debt security or other security. -/
  security : Bool
  /-- Art. 14(1): issued by a public body. -/
  publicBody : Bool
  /-- Art. 14: eligible for refinancing with the central banks of a country of establishment. -/
  eligibleForRefinancing : Bool
  /-- Art. 14(2): a bill held in portfolio purchased from credit institutions or customers. -/
  bill : Bool
  deriving DecidableEq, Repr

/-- Arts. 13 to 17: the assets item of a debt claim. -/
def claimItem (c : Claim) : Asset :=
  if c.homeCentralBankBalance && c.readilyAvailable && !c.security then .cash
  else if c.security then
    (if c.publicBody && c.eligibleForRefinancing then .treasuryBills else .debtSecurities)
  else if c.bill && c.eligibleForRefinancing then .treasuryBills
  else if c.onCreditInstitution then .loansToCreditInstitutions
  else .loansToCustomers

/-- Arts. 13 to 17: a debt claim is always in Assets items 1 to 5. -/
theorem claimItem_range (c : Claim) : 1 ≤ (claimItem c).number ∧ (claimItem c).number ≤ 5 := by
  unfold claimItem
  repeat' split
  all_goals decide

/-- Arts. 15(1) and 16 second paragraphs: a claim represented by a security is never in items 3
or 4. -/
theorem security_not_loan (c : Claim) (h : c.security = true) :
    claimItem c ≠ .loansToCreditInstitutions ∧ claimItem c ≠ .loansToCustomers := by
  unfold claimItem
  simp only [h, Bool.not_true, Bool.and_false, Bool.false_eq_true, ↓reduceIte]
  split <;> decide

/-- Arts. 18 to 21: the facts of a debt owed by the institution. -/
structure Debt where
  /-- Art. 21: contractually repaid only after the claims of all other creditors. -/
  contractuallySubordinated : Bool
  /-- Art. 20: debt securities or debts for which negotiable certificates have been issued. -/
  evidencedByCertificate : Bool
  /-- Art. 18(2): owed to a credit institution. -/
  owedToCreditInstitution : Bool
  deriving DecidableEq, Repr

/-- Arts. 18 to 21: the liabilities item of a debt. -/
def debtItem (d : Debt) : Liability :=
  if d.contractuallySubordinated then .subordinated
  else if d.evidencedByCertificate then .debtsEvidencedByCertificates
  else if d.owedToCreditInstitution then .owedToCreditInstitutions
  else .owedToCustomers

/-- Art. 21: a contractually subordinated liability is always in item 8, whether or not
evidenced by certificates. -/
theorem subordinated_item (d : Debt) (h : d.contractuallySubordinated = true) :
    debtItem d = .subordinated := by
  simp [debtItem, h]

/-- Arts. 18 to 21 and Art. 5: every debt is in one of the items of Art. 5. -/
theorem debtItem_art5 (d : Debt) : debtItem d ∈ art5Liabilities := by
  unfold debtItem
  repeat' split
  all_goals decide

/-- Art. 19(2) and Art. 11: the sub-items of Liabilities item 2. -/
def customerSubItem (savingsUnderNationalLaw onDemand : Bool) : String :=
  if savingsUnderNationalLaw then "2(a)" else if onDemand then "2(b)(ba)" else "2(b)(bb)"

/-- Art. 22: subscribed capital (equity capital under national law) is Liabilities item 9;
Art. 23: the revaluation reserve is item 12, other reserves item 11. -/
def equityItem (revaluationReserve otherReserve : Bool) : Liability :=
  if revaluationReserve then .revaluationReserve
  else if otherReserve then .reserves
  else .subscribedCapital

/-- Art. 20(2): own acceptances are those issued for its own refinancing where the institution is
the first party liable. -/
def ownAcceptance (ownRefinancing firstPartyLiable : Bool) : Bool :=
  ownRefinancing && firstPartyLiable

/-- Arts. 24 and 25: an off-balance sheet entry: underwriting third-party obligations is item 1,
an irrevocable commitment which could give rise to a risk is item 2. -/
def offBalanceItem (underwritesThirdParty irrevocableCommitment : Bool) : Option OffBalance :=
  if underwritesThirdParty then some .contingentLiabilities
  else if irrevocableCommitment then some .commitments
  else none

/-! ## Arts. 26 to 28: profit and loss account layouts -/

/-- Art. 27: the items of the vertical layout. The horizontal layout of Art. 28 uses the same
items, split between charges (A) and income (B). -/
inductive PL where
  | interestReceivable
  | interestPayable
  | incomeFromSecurities
  | commissionsReceivable
  | commissionsPayable
  | netFinancialOperations
  | otherOperatingIncome
  | generalAdministrative
  | valueAdjTangibleIntangible
  | otherOperatingCharges
  | valueAdjLoans
  | valueReadjLoans
  | valueAdjFinancialFixed
  | valueReadjFinancialFixed
  | taxOrdinary
  | ordinaryAfterTax
  | extraordinaryIncome
  | extraordinaryCharges
  | extraordinaryResult
  | taxExtraordinary
  | extraordinaryAfterTax
  | otherTaxes
  | resultForYear
  deriving DecidableEq, Repr

/-- Art. 27: the vertical layout in order. -/
def vertical : List PL :=
  [.interestReceivable, .interestPayable, .incomeFromSecurities, .commissionsReceivable,
    .commissionsPayable, .netFinancialOperations, .otherOperatingIncome, .generalAdministrative,
    .valueAdjTangibleIntangible, .otherOperatingCharges, .valueAdjLoans, .valueReadjLoans,
    .valueAdjFinancialFixed, .valueReadjFinancialFixed, .taxOrdinary, .ordinaryAfterTax,
    .extraordinaryIncome, .extraordinaryCharges, .extraordinaryResult, .taxExtraordinary,
    .extraordinaryAfterTax, .otherTaxes, .resultForYear]

/-- Art. 27: the title of each vertical item. -/
def PL.title : PL → String
  | .interestReceivable => "Interest receivable and similar income"
  | .interestPayable => "Interest payable and similar charges"
  | .incomeFromSecurities => "Income from securities"
  | .commissionsReceivable => "Commissions receivable"
  | .commissionsPayable => "Commissions payable"
  | .netFinancialOperations => "Net profit or net loss on financial operations"
  | .otherOperatingIncome => "Other operating income"
  | .generalAdministrative => "General administrative expenses"
  | .valueAdjTangibleIntangible => "Value adjustments in respect of Assets items 9 and 10"
  | .otherOperatingCharges => "Other operating charges"
  | .valueAdjLoans => "Value adjustments in respect of loans and advances and provisions for contingent liabilities and for commitments"
  | .valueReadjLoans => "Value re-adjustments in respect of loans and advances and provisions for contingent liabilities and for commitments"
  | .valueAdjFinancialFixed => "Value adjustments in respect of transferable securities held as financial fixed assets, participating interests and shares in affiliated undertakings"
  | .valueReadjFinancialFixed => "Value re-adjustments in respect of transferable securities held as financial fixed assets, participating interests and shares in affiliated undertakings"
  | .taxOrdinary => "Tax on profit or loss on ordinary activities"
  | .ordinaryAfterTax => "Profit or loss on ordinary activities after tax"
  | .extraordinaryIncome => "Extraordinary income"
  | .extraordinaryCharges => "Extraordinary charges"
  | .extraordinaryResult => "Extraordinary profit or loss"
  | .taxExtraordinary => "Tax on extraordinary profit or loss"
  | .extraordinaryAfterTax => "Extraordinary profit or loss after tax"
  | .otherTaxes => "Other taxes not shown under the preceding items"
  | .resultForYear => "Profit or loss for the financial year"

/-- Arts. 27 and 28: the lettered sub-items of the profit and loss items. -/
def PL.subItems : PL → List String
  | .incomeFromSecurities => ["(a) Income from shares and other variable-yield securities",
      "(b) Income from participating interests", "(c) Income from shares in affiliated undertakings"]
  | .generalAdministrative => ["(a) Staff costs", "(b) Other administrative expenses"]
  | _ => []

/-- Art. 27: there are 23 vertical items, all distinct. -/
theorem vertical_items : vertical.length = 23 ∧ vertical.Nodup := by decide

/-- Art. 28: horizontal layout, charges A 1 to A 15 (A 3: net loss on financial operations;
A 13: extraordinary loss after tax; A 15: profit for the financial year). -/
def horizontalA : List PL :=
  [.interestPayable, .commissionsPayable, .netFinancialOperations, .generalAdministrative,
    .valueAdjTangibleIntangible, .otherOperatingCharges, .valueAdjLoans, .valueAdjFinancialFixed,
    .taxOrdinary, .ordinaryAfterTax, .extraordinaryCharges, .taxExtraordinary,
    .extraordinaryAfterTax, .otherTaxes, .resultForYear]

/-- Art. 28: horizontal layout, income B 1 to B 11 (B 4: net profit on financial operations;
B 10: extraordinary profit after tax; B 11: loss for the financial year). -/
def horizontalB : List PL :=
  [.interestReceivable, .incomeFromSecurities, .commissionsReceivable, .netFinancialOperations,
    .valueReadjLoans, .valueReadjFinancialFixed, .otherOperatingIncome, .ordinaryAfterTax,
    .extraordinaryIncome, .extraordinaryAfterTax, .resultForYear]

/-- Art. 28: 15 charges items and 11 income items. -/
theorem horizontal_lengths : horizontalA.length = 15 ∧ horizontalB.length = 11 := by decide

/-- Arts. 27 and 28: every horizontal item is a vertical item, and the only vertical item with no
horizontal counterpart is item 19, "Extraordinary profit or loss". -/
theorem only_item19_unmatched :
    (horizontalA ++ horizontalB).all (vertical.contains ·) = true ∧
    vertical.filter (fun p => !(horizontalA.contains p || horizontalB.contains p)) =
      [.extraordinaryResult] := by decide

/-- Arts. 27 and 28: the vertical items that appear on both sides of the horizontal layout
(a net result that may be a profit or a loss). -/
theorem both_sides :
    vertical.filter (fun p => horizontalA.contains p && horizontalB.contains p) =
      [.netFinancialOperations, .ordinaryAfterTax, .extraordinaryAfterTax, .resultForYear] := by
  decide

/-- The sides of the horizontal layout of Art. 28. -/
inductive Side where
  /-- A: charges. -/
  | charges
  /-- B: income. -/
  | income
  deriving DecidableEq, Repr

/-- Art. 27: vertical item number `n`. -/
def vItem (n : Nat) : Option PL := vertical[n - 1]?

/-- Art. 28: horizontal item A `n` or B `n`. -/
def hItem : Side × Nat → Option PL
  | (.charges, n) => horizontalA[n - 1]?
  | (.income, n) => horizontalB[n - 1]?

/-- A citation of P&L items by vertical and horizontal numbers (headings of Arts. 29 to 34 and
the references of Arts. 40, 41 and 43). -/
structure Citation where
  /-- Vertical item numbers (Art. 27). -/
  vertical : List Nat
  /-- Horizontal items (Art. 28). -/
  horizontal : List (Side × Nat)
  deriving DecidableEq, Repr

/-- Arts. 27 and 28: a citation is consistent if all its items exist and the vertical and the
horizontal numbers name the same items. -/
def Citation.consistent (c : Citation) : Bool :=
  let vs := c.vertical.map vItem
  let hs := c.horizontal.map hItem
  vs.all Option.isSome && hs.all Option.isSome && vs.all (hs.contains ·) && hs.all (vs.contains ·)

/-- Art. 29 heading: Art. 27 items 1 and 2, Art. 28 items A 1 and B 1. -/
def art29Heading : Citation := ⟨[1, 2], [(.charges, 1), (.income, 1)]⟩
/-- Art. 30 heading: Art. 27 item 3, Art. 28 item B 2. -/
def art30Heading : Citation := ⟨[3], [(.income, 2)]⟩
/-- Art. 31 heading: Art. 27 items 4 and 5, Art. 28 items A 2 and B 3. -/
def art31Heading : Citation := ⟨[4, 5], [(.charges, 2), (.income, 3)]⟩
/-- Art. 32 heading: Art. 27 item 6, Art. 28 item A 3 or B 4. -/
def art32Heading : Citation := ⟨[6], [(.charges, 3), (.income, 4)]⟩
/-- Art. 33 heading: Art. 27 items 11 and 12, Art. 28 items A 7 and B 5. -/
def art33Heading : Citation := ⟨[11, 12], [(.charges, 7), (.income, 5)]⟩
/-- Art. 34 heading as printed: Art. 27 items 13 and 14, Art. 28 items A 8 and B 5. -/
def art34Heading : Citation := ⟨[13, 14], [(.charges, 8), (.income, 5)]⟩
/-- Art. 34 heading read with B 6 (the securities re-adjustment item of Art. 28). -/
def art34HeadingRead : Citation := ⟨[13, 14], [(.charges, 8), (.income, 6)]⟩
/-- Art. 40(5) and Art. 43(2)(c): Art. 27 items 1, 3, 4, 6 and 7, Art. 28 items B 1 to B 4 and
B 7. -/
def art40_5Items : Citation :=
  ⟨[1, 3, 4, 6, 7], [(.income, 1), (.income, 2), (.income, 3), (.income, 4), (.income, 7)]⟩
/-- Art. 40(6): Art. 27 item 8 or Art. 28 item A 4 (general administrative expenses). -/
def art40_6Items : Citation := ⟨[8], [(.charges, 4)]⟩
/-- Art. 41(2)(d): Art. 27 items 10 and 18 or Art. 28 items A 6 and A 11. -/
def art41_2dCharges : Citation := ⟨[10, 18], [(.charges, 6), (.charges, 11)]⟩
/-- Art. 41(2)(d): Art. 27 items 7 and 17 or Art. 28 items B 7 and B 9. -/
def art41_2dIncome : Citation := ⟨[7, 17], [(.income, 7), (.income, 9)]⟩

/-- Arts. 29 to 33, 40(5), 40(6), 41(2)(d) and 43(2)(c): the vertical and horizontal citations
name the same items. -/
theorem citations_consistent :
    [art29Heading, art30Heading, art31Heading, art32Heading, art33Heading, art40_5Items,
      art40_6Items, art41_2dCharges, art41_2dIncome].all Citation.consistent = true := by decide

/-- Art. 34: the heading as printed is inconsistent (B 5 is the loans re-adjustment of Art. 33);
with B 6 it is consistent. -/
theorem art34_heading_mismatch :
    art34Heading.consistent = false ∧ art34HeadingRead.consistent = true ∧
    hItem (.income, 5) = some .valueReadjLoans := by decide

/-- Art. 26: the presentations of the profit and loss account. -/
inductive PLLayout where
  /-- Art. 27. -/
  | vertical
  /-- Art. 28. -/
  | horizontal
  /-- Art. 26 second paragraph: statement of performance. -/
  | performanceStatement
  deriving DecidableEq, Repr

/-- Art. 26: the Member State's choices. -/
structure PLOptions where
  /-- Prescribes the vertical layout. -/
  vertical : Bool
  /-- Prescribes the horizontal layout. -/
  horizontal : Bool
  /-- Permits or requires a statement of performance. -/
  performance : Bool
  deriving DecidableEq, Repr

/-- Art. 26 first paragraph: the Member State prescribes at least one layout. -/
def PLOptions.valid (o : PLOptions) : Bool := o.vertical || o.horizontal

/-- Art. 26: whether a presentation is available; the statement of performance only if the
information is at least equivalent. -/
def plLayoutAllowed (o : PLOptions) (equivalent : Bool) : PLLayout → Bool
  | .vertical => o.vertical
  | .horizontal => o.horizontal
  | .performanceStatement => o.performance && equivalent

/-- Art. 26: a valid choice always leaves one of the two layouts available. -/
theorem some_layout (o : PLOptions) (h : o.valid = true) (e : Bool) :
    plLayoutAllowed o e .vertical = true ∨ plLayoutAllowed o e .horizontal = true := by
  simp only [PLOptions.valid, Bool.or_eq_true] at h
  exact h

/-! ## Arts. 29 to 34: contents of the P&L items -/

/-- Arts. 29 to 32: sources of income and charges. -/
inductive Source where
  /-- Art. 29(1): income from Assets items 1 to 5, discount spreading included. -/
  | incomeAssets1to5
  /-- Art. 29(2): charges on Liabilities items 1, 2, 3 and 8. -/
  | chargesLiabilities
  /-- Art. 29(3): covered forward contracts, similar to interest. -/
  | coveredForward
  /-- Art. 29(4): fees similar to interest, on a time basis or by reference to the amount. -/
  | timeBasedFee
  /-- Art. 30: dividends, income from shares in investment companies. -/
  | dividend
  /-- Art. 31: commissions for services supplied to third parties. -/
  | serviceCommission
  /-- Art. 31: charges for services rendered by third parties. -/
  | serviceCharge
  /-- Art. 32(2): exchange activities. -/
  | exchange
  /-- Art. 32(3): other buying and selling of financial instruments, precious metals included. -/
  | otherInstruments
  deriving DecidableEq, Repr

/-- Arts. 29 to 32: the vertical item of a source. -/
def sourceItem : Source → PL
  | .incomeAssets1to5 | .coveredForward | .timeBasedFee => .interestReceivable
  | .chargesLiabilities => .interestPayable
  | .dividend => .incomeFromSecurities
  | .serviceCommission => .commissionsReceivable
  | .serviceCharge => .commissionsPayable
  | .exchange | .otherInstruments => .netFinancialOperations

/-- Art. 29(2) and Art. 5: interest charges come from the same liabilities items as those of
Art. 5, subordinated liabilities included. -/
def art29ChargeItems : List Liability := art5Liabilities

/-- Arts. 32(1), 33(2), 34(1) and 37: the P&L item of the result on securities in Assets items 5
and 6 (financial fixed assets: Art. 34; trading portfolio or no Art. 37 option: Art. 32(1);
otherwise, with the Art. 37 option: Art. 33(2)). -/
def securitiesResultItem (art37Option financialFixed tradingPortfolio : Bool) : PL :=
  if financialFixed then .valueAdjFinancialFixed
  else if tradingPortfolio || !art37Option then .netFinancialOperations
  else .valueAdjLoans

/-- Art. 32(1): without the Art. 37 option every security that is not a financial fixed asset
goes to item 6. -/
theorem no_art37_item6 (t : Bool) : securitiesResultItem false false t = .netFinancialOperations := by
  cases t <;> rfl

/-- Arts. 33(3) and 34(2): adjustments and re-adjustments shown net if the Member State permits
set-off; then the separate note of 33(4) and 34(3) need not be given. -/
def separateNoteRequired (setOffPermitted material : Bool) : Bool := !setOffPermitted && material

/-! ## Arts. 35 to 39: valuation rules -/

/-- Art. 35(2): financial fixed assets: participating interests, shares in affiliated
undertakings and securities intended for continuing use. -/
def financialFixed (a : Asset) (continuingUse : Bool) : Bool :=
  a == .participatingInterests || a == .sharesInAffiliates ||
    ((a == .debtSecurities || a == .shares) && continuingUse)

/-- Art. 35(1), (2): Assets items 9 and 10 are always fixed assets; others if intended for use
on a continuing basis; financial fixed assets (Assets items 7 and 8 included) are fixed
assets. -/
def valuedAsFixed (a : Asset) (continuingUse : Bool) : Bool :=
  a == .intangibleAssets || a == .tangibleAssets || continuingUse || financialFixed a continuingUse

/-- Art. 35(1), (2): every financial fixed asset is valued as a fixed asset. -/
theorem financialFixed_valuedAsFixed (a : Asset) (c : Bool) (h : financialFixed a c = true) :
    valuedAsFixed a c = true := by
  simp [valuedAsFixed, h]

/-- Art. 35(1): items 9 and 10 are fixed assets whatever the intention. -/
theorem tangible_always_fixed : valuedAsFixed .tangibleAssets false = true := rfl

/-- Art. 35(3)(b): the premium (purchase price above the amount repayable at maturity). -/
def premium (purchase repayable : Nat) : Nat := purchase - repayable

/-- Art. 35(3)(c): the discount (purchase price below the amount repayable at maturity). -/
def discount (purchase repayable : Nat) : Nat := repayable - purchase

/-- Art. 35(3)(b), (c): a debt security has a premium or a discount, never both. -/
theorem premium_or_discount (p r : Nat) : premium p r = 0 ∨ discount p r = 0 := by
  unfold premium discount; omega

/-- Art. 35(3)(b): a write-off schedule of the premium is lawful if it writes it off completely
by repayment (a single charge is the default rule). -/
def premiumScheduleOK (prem : Nat) (instalments : List Nat) : Bool := instalments.sum == prem

/-- Art. 35(3)(b): charging the premium at once is always a lawful schedule. -/
theorem premium_at_once (prem : Nat) : premiumScheduleOK prem [prem] = true := by
  simp [premiumScheduleOK]

/-- Art. 36: the valuation of transferable securities not held as financial fixed assets. -/
inductive SecValuation where
  /-- Art. 36(1): purchase price (lower value under Art. 37(1)). -/
  | purchasePrice
  /-- Art. 36(2): higher market value at the balance sheet date. -/
  | marketValue
  deriving DecidableEq, Repr

/-- Art. 36(1), (2) and Art. 37(2)(c): the excess of market value over purchase price disclosed
in the notes (Art. 36(1) does not apply where the Member State exercises the Art. 37 option). -/
def art36Disclosure (art37Option : Bool) (v : SecValuation) (purchase market : Nat) : Nat :=
  match v with
  | .purchasePrice => if art37Option then 0 else market - purchase
  | .marketValue => market - purchase

/-- Art. 37(1) with Art. 39 of 78/660 (Art. 12(7) of 2013/34): the lower of purchase price and
market value. -/
def lowerOfCostOrMarket (purchase market : Nat) : Nat := min purchase market

/-- Art. 37(2)(a): the assets on which a hidden reserve may be made, valued after Art. 39 of
78/660. -/
structure Art37Base where
  /-- Assets item 3. -/
  loansToCreditInstitutions : Nat
  /-- Assets item 4. -/
  loansToCustomers : Nat
  /-- Securities of Assets items 5 and 6 neither financial fixed assets nor trading portfolio. -/
  liquiditySecurities : Nat
  deriving DecidableEq, Repr

/-- Art. 37(2)(a): the total amount of those assets. -/
def Art37Base.total (b : Art37Base) : Nat :=
  b.loansToCreditInstitutions + b.loansToCustomers + b.liquiditySecurities

/-- Art. 37(2)(a): a reserve (difference between the value under Art. 39 of 78/660 and the lower
value shown) is allowed if the Member State permits it, the prudence dictated by the particular
risks of banking requires it, and it is at most 4 % of the total (25 times the reserve at most
the total). -/
def hiddenReserveAllowed (msOption prudenceRequired : Bool) (b : Art37Base) (reserve : Nat) :
    Bool :=
  reserve == 0 || (msOption && prudenceRequired && decide (25 * reserve ≤ b.total))

/-- Art. 37(2)(a): the largest reserve, 4 % of the total rounded down. -/
def hiddenReserveCap (b : Art37Base) : Nat := b.total * 4 / 100

/-- Art. 37(2)(a): an allowed reserve is at most 4 % of the total. -/
theorem hiddenReserve_bound {o q : Bool} {b : Art37Base} {r : Nat}
    (h : hiddenReserveAllowed o q b r = true) : 100 * r ≤ 4 * b.total := by
  simp only [hiddenReserveAllowed, Bool.or_eq_true, beq_iff_eq, Bool.and_eq_true,
    decide_eq_true_eq] at h
  omega

/-- Art. 37(2)(a): without the national option there is no hidden reserve. -/
theorem no_option_no_reserve (q : Bool) (b : Art37Base) (r : Nat) :
    hiddenReserveAllowed false q b r = true ↔ r = 0 := by
  simp [hiddenReserveAllowed]

/-- Art. 37(2)(a): the cap itself is allowed. -/
theorem cap_allowed (b : Art37Base) :
    hiddenReserveAllowed true true b (hiddenReserveCap b) = true := by
  have h : 25 * (b.total * 4 / 100) ≤ b.total := by omega
  simp [hiddenReserveAllowed, hiddenReserveCap, h]

/-- Art. 37(2)(a): a smaller reserve is allowed whenever a larger one is. -/
theorem hiddenReserve_anti {o q : Bool} {b : Art37Base} {r r' : Nat} (hr : r' ≤ r)
    (h : hiddenReserveAllowed o q b r = true) : hiddenReserveAllowed o q b r' = true := by
  cases o <;> cases q <;> simp [hiddenReserveAllowed] at h ⊢ <;> omega

/-- Art. 37(2)(a): a larger base never forbids a reserve. -/
theorem hiddenReserve_mono_base {o q : Bool} {b b' : Art37Base} {r : Nat}
    (hb : b.total ≤ b'.total) (h : hiddenReserveAllowed o q b r = true) :
    hiddenReserveAllowed o q b' r = true := by
  cases o <;> cases q <;> simp [hiddenReserveAllowed] at h ⊢ <;> omega

/-- Art. 37(2)(b): the lower value is kept until the institution decides to adjust it. -/
def keptReserve (current : Nat) (adjustment : Option Nat) : Nat := adjustment.getD current

/-- Art. 38(1): the status of Liabilities item 6A in a Member State. -/
inductive FundStatus where
  /-- The Member State exercises the Art. 37 option: it must permit the item. -/
  | mustPermit
  /-- Otherwise it may permit it. -/
  | mayPermit
  deriving DecidableEq, Repr

/-- Art. 38(1): the status follows from the Art. 37 option. -/
def fundStatus (art37Option : Bool) : FundStatus :=
  if art37Option then .mustPermit else .mayPermit

/-- Art. 38(1): whether item 6A is available to institutions. -/
def fundAvailable (art37Option msPermits : Bool) : Bool := art37Option || msPermits

/-- Art. 38(1): an allocation to the fund is allowed where the item is available and the
particular risks of banking require it; the text sets no ceiling. -/
def fundAllocationAllowed (available requiredByBankingRisks : Bool) (_amount : Nat) : Bool :=
  available && requiredByBankingRisks

/-- Art. 38(1): a Member State using the Art. 37 option always has item 6A. -/
theorem art37_gives_fund (p : Bool) : fundAvailable true p = true := rfl

/-- Arts. 37 and 38: the fund has no 4 % ceiling: an allocation above the Art. 37 cap is allowed
in the fund but not as a hidden reserve. -/
theorem fund_uncapped :
    hiddenReserveAllowed true true ⟨1000000, 0, 0⟩ 40001 = false ∧
    fundAllocationAllowed true true 40001 = true := by decide

/-- Art. 38(2): the net balance of increases and decreases of the fund, shown separately in the
profit and loss account. -/
def fundNetMovement (increases decreases : Nat) : Int := (increases : Int) - decreases

/-- Art. 39: positions to translate. -/
inductive FxPosition where
  /-- Art. 39(1): assets and liabilities in foreign currency. -/
  | monetary
  /-- Art. 39(1): financial fixed, tangible and intangible assets not (specifically) covered. -/
  | fixedUncovered
  /-- Art. 39(2): uncompleted spot exchange transactions. -/
  | spot
  /-- Art. 39(2): uncompleted forward exchange transactions. -/
  | forward
  deriving DecidableEq, Repr

/-- Art. 39(1), (2): the rates. -/
inductive Rate where
  /-- Spot rate on the balance sheet date. -/
  | spotAtBalanceSheetDate
  /-- Rate on the date of acquisition. -/
  | historical
  /-- Forward rate on the balance sheet date. -/
  | forwardAtBalanceSheetDate
  deriving DecidableEq, Repr

/-- Art. 39(1), (2): the translation rate, with the national options. -/
def translationRate (msHistorical msForwardRate : Bool) : FxPosition → Rate
  | .monetary | .spot => .spotAtBalanceSheetDate
  | .fixedUncovered => if msHistorical then .historical else .spotAtBalanceSheetDate
  | .forward => if msForwardRate then .forwardAtBalanceSheetDate else .spotAtBalanceSheetDate

/-- Art. 39(1): without national options every position is translated at the spot rate. -/
theorem default_spot (p : FxPosition) :
    translationRate false false p = .spotAtBalanceSheetDate := by
  cases p <;> rfl

/-! ## Arts. 40 and 41: notes on the accounts -/

/-- Art. 40(2)(a): a subordinated borrowing is described individually if it exceeds 10 % of the
total subordinated liabilities. -/
def largeBorrowings (l : List Nat) : List Nat := l.filter (fun b => decide (l.sum < 10 * b))

/-- Helper for Art. 40(2)(a): the borrowings above a tenth of `T`, counted with weight `T + 1`,
weigh at most ten times their sum. -/
theorem large_count_mul (T : Nat) (l : List Nat) :
    (l.filter (fun b => decide (T < 10 * b))).length * (T + 1) ≤
      10 * (l.filter (fun b => decide (T < 10 * b))).sum := by
  induction l with
  | nil => simp
  | cons b l ih =>
    rw [List.filter_cons]
    by_cases h : T < 10 * b
    · have hp : decide (T < 10 * b) = true := decide_eq_true h
      simp only [hp, ↓reduceIte, List.length_cons, List.sum_cons]
      rw [Nat.mul_add 10, Nat.succ_mul]
      generalize (List.filter (fun b => decide (T < 10 * b)) l).length * (T + 1) = x at ih ⊢
      omega
    · have hp : decide (T < 10 * b) = false := by simp [h]
      simp only [hp, Bool.false_eq_true, ↓reduceIte]
      exact ih

/-- Helper for Art. 40(2)(a): a filtered list sums to at most the whole. -/
theorem filter_sum_le (p : Nat → Bool) (l : List Nat) : (l.filter p).sum ≤ l.sum := by
  induction l with
  | nil => simp
  | cons b l ih =>
    rw [List.filter_cons]
    by_cases h : p b = true
    · simp only [h, ↓reduceIte, List.sum_cons]; omega
    · simp only [Bool.not_eq_true] at h
      simp only [h, Bool.false_eq_true, ↓reduceIte, List.sum_cons]; omega

/-- Art. 40(2)(a): at most nine subordinated borrowings can each exceed 10 % of the total. -/
theorem largeBorrowings_le_nine (l : List Nat) : (largeBorrowings l).length ≤ 9 := by
  have h1 := large_count_mul l.sum l
  have h2 := filter_sum_le (fun b => decide (l.sum < 10 * b)) l
  show (l.filter (fun b => decide (l.sum < 10 * b))).length ≤ 9
  generalize (l.filter (fun b => decide (l.sum < 10 * b))).length = n at h1 ⊢
  generalize (l.filter (fun b => decide (l.sum < 10 * b))).sum = s at h1 h2
  generalize l.sum = S at h1 h2
  rcases Nat.lt_or_ge n 10 with h | h
  · omega
  · have h3 : 10 * (S + 1) ≤ n * (S + 1) := Nat.mul_le_mul_right _ h
    omega

/-- Art. 40(3)(a): the remaining maturity bands. -/
inductive MaturityBand where
  /-- Not more than three months. -/
  | upTo3Months
  /-- More than three months but not more than one year. -/
  | upTo1Year
  /-- More than one year but not more than five years. -/
  | upTo5Years
  /-- More than five years. -/
  | over5Years
  deriving DecidableEq, Repr

/-- Art. 40(3)(a): order of the bands. -/
def MaturityBand.rank : MaturityBand → Nat
  | .upTo3Months => 0
  | .upTo1Year => 1
  | .upTo5Years => 2
  | .over5Years => 3

/-- Art. 40(3)(a): the band of an amount falling due on `due`, from the balance sheet date `bs`
(each instalment is classified by its own due date). -/
def maturityBand (bs due : Date) : MaturityBand :=
  if due.toDays ≤ (bs.addMonths 3).toDays then .upTo3Months
  else if due.toDays ≤ (bs.addMonths 12).toDays then .upTo1Year
  else if due.toDays ≤ (bs.addMonths 60).toDays then .upTo5Years
  else .over5Years

/-- Art. 40(3)(a): a later due date never falls in a shorter band. -/
theorem maturityBand_mono (bs : Date) {d₁ d₂ : Date} (h : d₁.toDays ≤ d₂.toDays) :
    (maturityBand bs d₁).rank ≤ (maturityBand bs d₂).rank := by
  unfold maturityBand
  repeat' split
  all_goals simp only [MaturityBand.rank] <;> omega

/-- Art. 40(3)(a) third subparagraph: the amounts of instalments falling in a band. -/
def bandTotal (bs : Date) (instalments : List (Date × Nat)) (band : MaturityBand) : Nat :=
  ((instalments.filter (fun x => maturityBand bs x.1 == band)).map (·.2)).sum

/-- Arts. 40(5) and 43(2)(c): the sum of vertical items 1, 3, 4, 6 and 7 (B 1, B 2, B 3, B 4 and
B 7), which replaces net turnover; a net loss on financial operations counts as zero. -/
def grossIncome (interest securities commissions netFinancialProfit otherIncome : Nat) : Nat :=
  interest + securities + commissions + netFinancialProfit + otherIncome

/-- Art. 40(7): the bodies whose members' loans are disclosed. -/
inductive Body where
  | administrative
  | managerial
  | supervisory
  deriving DecidableEq, Repr

/-- Art. 40(7): only the total of advances, credits and guarantees per category. -/
def bodyTotal (loans : List (Body × Nat)) (b : Body) : Nat :=
  ((loans.filter (fun x => x.1 == b)).map (·.2)).sum

/-- Art. 41(2): the further information required in the notes. -/
inductive Note41 where
  /-- (a) listed and unlisted securities of Assets items 5 to 8. -/
  | listedUnlisted
  /-- (b) securities of items 5 and 6 held or not as financial fixed assets, and the criterion. -/
  | fixedOrNot
  /-- (c) value of leasing transactions. -/
  | leasing
  /-- (d) main components of other assets, other liabilities and other or extraordinary items. -/
  | mainComponents
  /-- (e) charges paid on subordinated liabilities. -/
  | subordinatedCharges
  /-- (f) management and agency services where material. -/
  | agencyServices
  /-- (g) assets and liabilities in foreign currencies. -/
  | foreignCurrency
  /-- (h) unmatured forward transactions. -/
  | forwards
  deriving DecidableEq, Repr

/-- Art. 41(2): the list of points. -/
def notes41 : List Note41 :=
  [.listedUnlisted, .fixedOrNot, .leasing, .mainComponents, .subordinatedCharges,
    .agencyServices, .foreignCurrency, .forwards]

/-- Art. 41(1): value adjustments on fixed assets are shown separately unless the Member State
permits set-off under Art. 34(2). -/
def valueAdjustmentsSeparate (art34SetOff : Bool) : Bool := !art34SetOff

/-! ## Arts. 42 and 43: consolidated accounts -/

/-- Art. 42: the parent undertaking. -/
structure Parent where
  /-- Art. 42(1): a credit institution. -/
  creditInstitution : Bool
  /-- Art. 42(2): its sole object is to acquire, manage and turn to profit holdings. -/
  pureHolding : Bool
  /-- Art. 42(2): its subsidiaries are exclusively or mainly credit institutions. -/
  subsidiariesMainlyCI : Bool
  deriving DecidableEq, Repr

/-- Art. 42: consolidated accounts under this Directive; a financial holding parent is covered
unless the Member State has recourse to Art. 5 of Directive 83/349. -/
def consolidatesUnderDirective (msUsesArt5 : Bool) (p : Parent) : Bool :=
  p.creditInstitution || (!msUsesArt5 && p.pureHolding && p.subsidiariesMainlyCI)

/-- Art. 43(2)(a): Art. 6 of Directive 83/349 (size exemption, Art. 23(2) of 2013/34) does not
apply: no bank group is exempt on grounds of size. -/
def bankSizeExempt (_mediumOption : Bool) (_g : EuLaw.Company.Accounting.GroupSize) : Bool :=
  false

/-- Art. 43(2)(a) agrees with Art. 23(1), (2) of 2013/34 for groups containing a public-interest
entity (`Company.Accounting.consolidationExempt`). -/
theorem bankSizeExempt_eq (m : Bool) (g : EuLaw.Company.Accounting.GroupSize) :
    bankSizeExempt m g = EuLaw.Company.Accounting.consolidationExempt m g true := by
  simp [bankSizeExempt, EuLaw.Company.Accounting.consolidationExempt]

/-- Art. 43(2)(b): the exemption of an intermediate parent (Art. 7 of 83/349, Art. 23(3) and (4)
of 2013/34) with the additional conditions the Member State may impose: the parent guarantees the
exempted undertaking's commitments and is a credit institution. -/
def bankIntermediateExempt (msExtra : Bool) (p : EuLaw.Company.Accounting.IntermediateParent)
    (parentGuarantees parentIsCreditInstitution : Bool) : Bool :=
  EuLaw.Company.Accounting.intermediateExempt p &&
    (!msExtra || (parentGuarantees && parentIsCreditInstitution))

/-- Art. 43(2)(b): the additional conditions only narrow the 2013/34 exemption. -/
theorem bankIntermediate_le (m : Bool) (p : EuLaw.Company.Accounting.IntermediateParent)
    (g c : Bool) (h : bankIntermediateExempt m p g c = true) :
    EuLaw.Company.Accounting.intermediateExempt p = true := by
  simp only [bankIntermediateExempt, Bool.and_eq_true] at h
  exact h.1

/-- Art. 43(2)(b): below 90 % there is still no exemption. -/
theorem bankIntermediate_below_90 (m : Bool) (p : EuLaw.Company.Accounting.IntermediateParent)
    (g c : Bool) (h : p.holdingPct < 90) : bankIntermediateExempt m p g c = false := by
  simp [bankIntermediateExempt, EuLaw.Company.Accounting.intermediate_below_90 p h]

/-- Art. 43(2)(d): a credit institution subsidiary left out because its shares are held
temporarily for a rescue: its accounts are attached to the consolidated accounts. -/
def rescueAccountsAttached (excludedArt13_3c temporaryRescueHolding : Bool) : Bool :=
  excludedArt13_3c && temporaryRescueHolding

/-! ## Arts. 44 to 48: publication, audit, final provisions -/

/-- Art. 44(1), (2) and (4): the Member States where the accounts are published: the home State
and every State with a branch. -/
def publicationStates {C : Type} (home : C) (branchStates : List C) : List C :=
  home :: branchStates

/-- Art. 44(4): every branch State receives the accounts. -/
theorem published_in_branch_states {C : Type} (home : C) (bs : List C) (c : C) (h : c ∈ bs) :
    c ∈ publicationStates home bs := List.mem_cons_of_mem _ h

/-- Art. 44(1) and (3): the price of a copy may not exceed its administrative cost. -/
def copyPriceLawful (price administrativeCost : Nat) : Bool := decide (price ≤ administrativeCost)

/-- Art. 45: a Member State may keep the statutory audit of public savings banks with their
existing supervisory body if the person responsible meets Arts. 3 to 9 of Directive 84/253. -/
def savingsBankAuditDerogation (publicSavingsBank reservedToSupervisor meetsArts3to9 : Bool) :
    Bool :=
  publicSavingsBank && reservedToSupervisor && meetsArts3to9

/-- Art. 47(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨1990, 12, 31⟩

/-- Art. 47(2): the deferred first application, financial years beginning on 1 January 1993 or
during 1993. -/
def deferredStart : Date := ⟨1993, 1, 1⟩

/-- Art. 47(2): whether a financial year is under the national rules where the Member State
deferred the first application (from the financial year beginning in 1993). -/
def firstApplies (msDefers : Bool) (fyStart : Date) : Bool :=
  !msDefers || decide (deferredStart.toDays ≤ fyStart.toDays)

/-- Art. 48 and Art. 40(3)(a) fourth subparagraph: five years after the date of Art. 47(2). -/
def reviewDate : Date := deferredStart.addMonths 60

/-- Arts. 47 and 48: the review date comes after the transposition deadline. -/
theorem review_after_transposition : transpositionDeadline.toDays < reviewDate.toDays := by decide

/-- Art. 49 of 31986L0635: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art49Addressees : List String := ["Member States"]

end EuLaw.Banking.BankAccounts

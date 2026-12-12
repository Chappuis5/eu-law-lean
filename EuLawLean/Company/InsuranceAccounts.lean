import EuLawLean.Time.Calendar
import EuLawLean.Economy.Euro
import EuLawLean.Company.Audit
import EuLawLean.Company.Accounting

/-!
# Council Directive 91/674/EEC on the annual accounts and consolidated accounts of insurance undertakings

Council Directive 91/674/EEC of 19 December 1991 on the annual accounts and consolidated
accounts of insurance undertakings, OJ L 374, 31.12.1991, p. 7,
ELI <http://data.europa.eu/eli/dir/1991/674/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31991L0674>.

## Version used

Consolidated version 01991L0674-20060905, retrieved from CELLAR on 11 December 2026. It includes
the two amending acts recorded by CELLAR, both earlier than that version: Directive 2003/51/EC
(M1: the second sentence of Art. 1(1) and Art. 1(2), Art. 4 on Lloyd's, the label of liabilities
item E, the derogation in Art. 46(5), Art. 46(6) and Art. 46a on fair value) and Directive
2006/46/EC (M2: the list of Articles of Directive 78/660/EEC applied by Art. 1(1)). No later
amending act is recorded. The consolidated text notes that references to the ecu are to be read
as references to the euro from 1 January 1999 (Regulation 1103/97, reused through
`EuLaw.Economy.Euro.ecuToEuro`). Pending proposals were not checked against their text; none is
modelled.

Case law: CELLAR links one judgment, C-160/06 Commission v Italy (8 March 2007, read in this
run). Its operative part only finds that Italy failed to transpose Directive 2003/51/EC in time;
it does not interpret this Directive and is not modelled.

## Checked figures and rules

* Art. 1(1) second sentence: Arts. 46, 47, 48, 51 and 53 do not apply to items valued under
  Section 7a (fair value) of Directive 78/660/EEC; Art. 46a applies instead.
* Art. 2(1): scope (points (a) to (c)), with the exclusions and the inclusion of Art. 4 bodies of
  Directive 73/239/EEC whose activity is wholly or mainly insurance; Art. 2(2): group pension
  funds administered in the undertaking's own name, third-party assets.
* Art. 3: life rules for health insurance written on the technical principles of life assurance;
  Art. 26 third paragraph: ageing reserves.
* Art. 4: Lloyd's and its syndicates; aggregate accounts by cumulation of syndicate accounts.
* Art. 5: combination of items only for Arabic-numeral balance-sheet items other than technical
  provisions and for lettered profit and loss items other than I(1), I(4), II(1), II(5), II(6).
* Art. 6: the balance-sheet layout, assets A to H and liabilities A to I, as item lists; Art. 22
  (item Ba); Art. 24(3) (item Da, six sub-items, never combined).
* Arts. 8 to 17, 19 to 21, 26, 29, 31, 32: which item an asset or liability goes to.
* Art. 18: deferred acquisition costs; Art. 54: on the unearned-premium basis.
* Arts. 24, 25 and 30: reinsurance amounts, the item label with unexpired risks, the
  equalisation provision only for amounts required by law or administrative rules.
* Arts. 27, 28, 56 to 61: life assurance provision, claims outstanding (IBNR, settlement costs,
  subrogation and salvage, Art. 60(1)(e) asset option), unearned premiums pro rata temporis,
  unexpired risks, explicit discounting only with an average settlement date at least four years
  after the accounting date and a rate within three caps (Art. 60(1)(g)), Methods 1 and 2 of
  Art. 61 (replacement by the end of the third year after the underwriting year, a lag of at most
  12 months).
* Art. 33: which technical account each class uses; Art. 34: the profit and loss layout
  (technical accounts I and II, non-technical account III) as item lists and as a computation.
* Arts. 35, 36, 38: gross premiums written, outward reinsurance premiums, claims incurred and the
  run-off difference of Art. 38(2).
* Arts. 42 and 43: where investment income goes; the allocated investment return transfers do
  not change the profit or loss for the year. Art. 44: unrealised gains and losses. Art. 67: the
  consolidated-accounts option.
* Arts. 45, 46, 46a: purchase price as the rule, current value by national option for C, current
  (or fair) value for D, disclosure of the other value, uniform method per item, the transitional
  disclosure dates five and three years after the Art. 70(1) date.
* Art. 48: market value on the balance-sheet date or the last trading day before, less
  realisation costs; Art. 49: land and buildings valued at least every five years, the downward
  ratchet, purchase price as fallback.
* Arts. 50 to 53: the items to which Arts. 33, 35, 38 and 39 of Directive 78/660/EEC apply.
* Art. 55: debt securities at purchase price or amount repayable, premium charged at once or
  written off in instalments, discount released in instalments.
* Art. 63: notes for non-life (10 groups of classes, the 10 % reinsurance-acceptance split, the
  ECU 10 million group threshold and the three largest groups), life (10 % thresholds) and the
  geographical split (5 %); Art. 64: total commissions.
* Arts. 65 and 66: consolidated accounts, insurance holding parents, Arts. 4, 6 and 40 of
  Directive 83/349/EEC excluded, gross premiums in place of fixed assets and turnover, unified
  management through reinsurance links, the six-month balance-sheet date rule, the exceptions
  to Arts. 26(1)(c) and 29 of Directive 83/349/EEC.
* Art. 68: publication, availability at the head office, copies at no more than administrative
  cost.
* Arts. 70 and 71: transposition before 1 January 1994, optional first application to financial
  years beginning in 1995, review five years later.

Not modelled: the definitions of Arts. 19, 29 and 39 to 41 beyond the item they feed, Art. 23
(Art. 20 of Directive 78/660/EEC applied to technical provisions), Art. 7 (only as a Boolean),
Art. 47 (reference to Art. 33(2), (3) of Directive 78/660/EEC), Art. 59 (actuarial computation),
Art. 62 (equalisation valuation left to Member States), Art. 68(4) (sanctions), Art. 69 (contact committee), Art. 72 (addressees). The content of
Directives 78/660/EEC and 83/349/EEC to which Arts. 1, 45 to 53 and 65 to 66 refer is not
modelled here; the Accounting Directive 2013/34 is in `EuLaw.Company.Accounting`.

## Assumptions

* The Directive still refers to Directives 73/239/EEC, 79/267/EEC, 78/660/EEC and 83/349/EEC.
  Those were repealed later; their successors and correlation tables were not read in this run,
  so the references are kept as written, and the scope facts of Art. 2(1) are inputs.
* Art. 2(2): the Article does not say how funds administered in the undertaking's own name
  without legal title are shown; `thirdPartyPresentations` returns `none` for them.
* Art. 6: when reinsurance amounts are shown as assets under Da (Art. 24(3)), the liabilities
  technical provisions show only the gross amount. The stray "(-)" after the gross amount of
  liabilities item C(2) in the consolidated text is read as a typographical slip.
* Art. 33(4): "undertakings underwriting direct non-life-insurance and also reinsurance" is read
  as undertakings that write no direct life business.
* Art. 34 computation: amounts in cents (`Int`); items marked "(-)" are entered as positive
  amounts and subtracted; items marked "(+ / -)" are entered with the sign of their effect on
  the heading to which they belong.
* Art. 54: "a basis compatible with that used for unearned premiums" is modelled as the same pro
  rata temporis fraction (`proRata`).
* Art. 60(1)(g)(v): "must not exceed either of the following" is read as not exceeding each of
  the two figures; rates are in basis points.
* Art. 61: financial years of 12 months, so the end of the third year following the underwriting
  year is 36 months after the end of the underwriting year.
* Art. 63: "10 % or more" is inclusive; "does not exceed" ECU 10 million, 10 % and 5 % make the
  disclosure required only above the figure. Ties for third place among the largest groups of
  classes are all disclosed.
* Art. 66(5): a balance-sheet date after the consolidated balance-sheet date is not covered;
  six months are counted with `Date.addMonths` (same day number, so 30 June reaches
  30 December).
* Art. 70(1): the "date referred to in Article 70(1)" (Art. 46(3)) is 1 January 1994; the date
  of Art. 70(2) (Art. 71) is 1 January 1995.
* Bridge to other modules: an insurance undertaking under Art. 2(1) or Art. 4 is taken to be an
  `insurer` in `EuLaw.Company.Audit` (Art. 2(13) of Directive 2006/43/EC as modelled there), so
  it is a public-interest entity with no size derogation in `EuLaw.Company.Accounting`. The
  public-interest entity definitions were not re-read in this run.
-/

namespace EuLaw.Company.InsuranceAccounts

open EuLaw.Time

/-! ## Scope (Arts. 2 to 4) -/

/-- Art. 2(1) and Art. 4(1): the facts that decide whether an undertaking is an insurance
undertaking. -/
structure Undertaking where
  /-- A company or firm within the meaning of the second paragraph of Art. 58 of the Treaty. -/
  companyOrFirm : Bool := true
  /-- Art. 2(1)(a): an undertaking within the meaning of Art. 1 of Directive 73/239/EEC. -/
  nonLifeUndertaking : Bool := false
  /-- Art. 2(1)(a): a mutual association excluded from Directive 73/239/EEC by its Art. 3. -/
  excludedNonLifeMutual : Bool := false
  /-- Art. 2(1)(a): a body referred to in Art. 4(a), (b), (c) or (e) of Directive 73/239/EEC. -/
  art4Body : Bool := false
  /-- Art. 2(1)(a): the activity consists wholly or mainly in carrying on insurance business. -/
  mainlyInsurance : Bool := true
  /-- Art. 2(1)(b): an undertaking within the meaning of Art. 1 of Directive 79/267/EEC. -/
  lifeUndertaking : Bool := false
  /-- Art. 2(1)(b): a body or mutual association referred to in Art. 2(2), (3) or 3 of
  Directive 79/267/EEC. -/
  excludedLifeBody : Bool := false
  /-- Art. 2(1)(c): carries on reinsurance business. -/
  reinsurance : Bool := false
  /-- Art. 4(1): Lloyd's or a Lloyd's syndicate. -/
  lloyds : Bool := false
  deriving Repr, DecidableEq

/-- Art. 2(1)(a): non-life undertakings (less excluded mutuals) and Art. 4 bodies whose activity
is wholly or mainly insurance. -/
def pointA (u : Undertaking) : Bool :=
  (u.nonLifeUndertaking && !u.excludedNonLifeMutual) || (u.art4Body && u.mainlyInsurance)

/-- Art. 2(1)(b): life undertakings, less the excluded bodies and mutual associations. -/
def pointB (u : Undertaking) : Bool := u.lifeUndertaking && !u.excludedLifeBody

/-- Art. 2(1)(c): undertakings carrying on reinsurance business. -/
def pointC (u : Undertaking) : Bool := u.reinsurance

/-- Art. 2(1) last subparagraph and Art. 4(1): an "insurance undertaking" for this Directive. -/
def isInsuranceUndertaking (u : Undertaking) : Bool :=
  (u.companyOrFirm && (pointA u || pointB u || pointC u)) || u.lloyds

/-- Art. 4(1): Lloyd's and its syndicates are insurance undertakings whatever their form. -/
theorem lloyds_in_scope (u : Undertaking) (h : u.lloyds = true) :
    isInsuranceUndertaking u = true := by
  simp [isInsuranceUndertaking, h]

/-- Art. 2(1): only companies and firms are covered (Lloyd's apart). -/
theorem not_company_out (u : Undertaking) (h1 : u.companyOrFirm = false)
    (h2 : u.lloyds = false) : isInsuranceUndertaking u = false := by
  simp [isInsuranceUndertaking, h1, h2]

/-- Art. 2(1)(c): every company carrying on reinsurance is covered. -/
theorem reinsurer_in_scope (u : Undertaking) (h1 : u.companyOrFirm = true)
    (h2 : u.reinsurance = true) : isInsuranceUndertaking u = true := by
  simp [isInsuranceUndertaking, pointC, h1, h2]

/-- Art. 2(1)(a): an Art. 4 body whose activity is not wholly or mainly insurance is not
covered on that ground. -/
theorem art4Body_not_mainly (u : Undertaking) (h : u.mainlyInsurance = false) :
    (u.art4Body && u.mainlyInsurance) = false := by
  simp [h]

/-- Art. 2(2): how assets are shown. -/
inductive Presentation where
  /-- In the balance sheet, the total shown separately or in the notes. -/
  | onBalanceSheet
  /-- As off-balance-sheet items (national option). -/
  | offBalanceSheet
  /-- Not shown in the balance sheet. -/
  | notShown
  deriving Repr, DecidableEq

/-- Art. 2(2): assets administered or acquired for third parties. -/
structure ThirdPartyAssets where
  /-- Funds of a group pension fund within the meaning of Art. 1(2)(c) and (d) of
  Directive 79/267/EEC. -/
  groupPensionFund : Bool
  /-- Administered or acquired in the undertaking's own name (otherwise in the name of the
  third parties). -/
  inOwnName : Bool
  /-- The undertaking acquires legal title to the assets. -/
  legalTitle : Bool
  /-- Special rules exclude the funds from the assets available for distribution on winding up. -/
  ringFenced : Bool
  deriving Repr, DecidableEq

/-- Art. 2(2): the permitted presentations; `none` where the Article says nothing. -/
def thirdPartyPresentations (msOffBalanceOption : Bool) (a : ThirdPartyAssets) :
    Option (List Presentation) :=
  if !a.inOwnName then some [.notShown]
  else if a.groupPensionFund && a.legalTitle then
    if msOffBalanceOption && a.ringFenced then some [.onBalanceSheet, .offBalanceSheet]
    else some [.onBalanceSheet]
  else none

/-- Art. 2(2) second subparagraph: assets acquired in the name of third parties are never shown. -/
theorem thirdParty_name_notShown (o : Bool) (a : ThirdPartyAssets) (h : a.inOwnName = false) :
    thirdPartyPresentations o a = some [.notShown] := by
  simp [thirdPartyPresentations, h]

/-- Art. 3: whether the life-assurance provisions apply to health insurance. `onlyHealth`: the
undertaking underwrites only health insurance; `lifeBasis`: exclusively or principally on the
technical principles of life assurance; `jointOption`: the Member State applies the second
paragraph to joint undertakings; `significant`: that activity is significant. -/
def lifeRulesForHealth (onlyHealth lifeBasis jointOption significant : Bool) : Bool :=
  lifeBasis && (onlyHealth || (jointOption && significant))

/-- Art. 26 third paragraph: item C(6) includes the ageing reserves unless the option in the second
paragraph of Art. 3 is exercised. -/
def ageingReservesInOtherTP (jointOption : Bool) : Bool := !jointOption

/-- Art. 4(2): Lloyd's aggregate accounts, the cumulation of all syndicate accounts (any figure,
in cents). -/
def aggregateAccounts (syndicates : List Int) : Int := syndicates.sum

/-- Art. 4(2): cumulation is additive across groups of syndicates. -/
theorem aggregate_append (a b : List Int) :
    aggregateAccounts (a ++ b) = aggregateAccounts a + aggregateAccounts b := by
  simp [aggregateAccounts, List.sum_append]

/-! ## Balance sheet layout (Arts. 5, 6, 22, 24(3)) -/

/-- Art. 6 (with Art. 24(3), item Da): the headings of the assets side. -/
inductive AssetHeading where
  | A | B | C | D | Da | E | F | G | H
  deriving Repr, DecidableEq

/-- Art. 6 (with Art. 22, item Ba): the headings of the liabilities side. -/
inductive LiabilityHeading where
  | A | B | Ba | C | D | E | F | G | H | I
  deriving Repr, DecidableEq

/-- Art. 6, liabilities C and D: the gross amount (a) and the reinsurance amount (b). -/
inductive Split where
  | none | gross | reinsurance
  deriving Repr, DecidableEq

/-- Art. 6: a line of the balance sheet: heading letter, Roman numeral (0 if none), Arabic numeral
(0 if none), split, label. -/
structure Line (H : Type) where
  /-- Capital-letter heading. -/
  heading : H
  /-- Roman numeral, 0 if none. -/
  roman : Nat
  /-- Arabic numeral, 0 if none. -/
  arabic : Nat
  /-- Gross or reinsurance amount, for technical provisions. -/
  split : Split
  /-- Label as in Art. 6. -/
  label : String
  deriving Repr

/-- Art. 6: the position of a line, without its label. -/
def Line.ref {H : Type} (l : Line H) : H × Nat × Nat × Split := (l.heading, l.roman, l.arabic, l.split)

/-- Helper for Art. 6: an assets line. -/
def aL (h : AssetHeading) (r n : Nat) (label : String) : Line AssetHeading := ⟨h, r, n, .none, label⟩

/-- Helper for Art. 6: a liabilities line. -/
def lL (h : LiabilityHeading) (r n : Nat) (label : String) : Line LiabilityHeading :=
  ⟨h, r, n, .none, label⟩

/-- Art. 6, assets A to D. -/
def assetsAtoD : List (Line AssetHeading) :=
  [aL .A 0 0 "Subscribed capital unpaid",
   aL .B 0 0 "Intangible assets",
   aL .C 1 0 "Land and buildings",
   aL .C 2 1 "Shares in affiliated undertakings",
   aL .C 2 2 "Debt securities issued by, and loans to, affiliated undertakings",
   aL .C 2 3 "Participating interests",
   aL .C 2 4 "Debt securities issued by, and loans to, undertakings linked by a participating interest",
   aL .C 3 1 "Shares and other variable-yield securities and units in unit trusts",
   aL .C 3 2 "Debt securities and other fixed-income securities",
   aL .C 3 3 "Participation in investment pools",
   aL .C 3 4 "Loans guaranteed by mortgages",
   aL .C 3 5 "Other loans",
   aL .C 3 6 "Deposits with credit institutions",
   aL .C 3 7 "Other",
   aL .C 4 0 "Deposits with ceding undertakings",
   aL .D 0 0 "Investments for the benefit of life-assurance policyholders who bear the investment risk"]

/-- Art. 24(3): item Da, reinsurers' share of technical provisions, six sub-items. -/
def assetsDa : List (Line AssetHeading) :=
  [aL .Da 0 1 "Provision for unearned premiums",
   aL .Da 0 2 "Life assurance provision",
   aL .Da 0 3 "Claims outstanding",
   aL .Da 0 4 "Provisions for bonuses and rebates",
   aL .Da 0 5 "Other technical provisions",
   aL .Da 0 6 "Technical provisions for life-assurance policies where the investment risk is borne by the policyholders"]

/-- Art. 6, assets E to H. -/
def assetsEtoH : List (Line AssetHeading) :=
  [aL .E 1 1 "Policyholders",
   aL .E 1 2 "Intermediaries",
   aL .E 2 0 "Debtors arising out of reinsurance operations",
   aL .E 3 0 "Other debtors",
   aL .E 4 0 "Subscribed capital called but not paid",
   aL .F 1 0 "Tangible assets and stocks",
   aL .F 2 0 "Cash at bank and in hand",
   aL .F 3 0 "Own shares",
   aL .F 4 0 "Other",
   aL .G 1 0 "Accrued interest and rent",
   aL .G 2 0 "Deferred acquisition costs",
   aL .G 3 0 "Other prepayments and accrued income",
   aL .H 0 0 "Loss for the financial year"]

/-- Art. 6 with Art. 24(3): the assets side; `reinsAsAssets` when the Member State requires or
permits reinsurance amounts to be shown as assets. -/
def assetLines (reinsAsAssets : Bool) : List (Line AssetHeading) :=
  assetsAtoD ++ (if reinsAsAssets then assetsDa else []) ++ assetsEtoH

/-- Art. 6 and Art. 24: a technical provision with its gross and reinsurance amounts (only the
gross amount when reinsurance is shown under assets Da). -/
def tpLines (reinsAsAssets : Bool) (h : LiabilityHeading) (n : Nat) (label : String) :
    List (Line LiabilityHeading) :=
  if reinsAsAssets then [⟨h, 0, n, .gross, label⟩]
  else [⟨h, 0, n, .gross, label⟩, ⟨h, 0, n, .reinsurance, label⟩]

/-- Art. 6 with Arts. 22 and 24(3): the liabilities side; `fundOption` when the Member State
permits the fund for future appropriations (item Ba). -/
def liabilityLines (reinsAsAssets fundOption : Bool) : List (Line LiabilityHeading) :=
  [lL .A 1 0 "Subscribed capital or equivalent funds",
   lL .A 2 0 "Share premium account",
   lL .A 3 0 "Revaluation reserve",
   lL .A 4 0 "Reserves",
   lL .A 5 0 "Profit or loss brought forward",
   lL .A 6 0 "Profit or loss for the financial year",
   lL .B 0 0 "Subordinated liabilities"] ++
  (if fundOption then [lL .Ba 0 0 "Fund for future appropriations"] else []) ++
  tpLines reinsAsAssets .C 1 "Provision for unearned premiums" ++
  tpLines reinsAsAssets .C 2 "Life assurance provision" ++
  tpLines reinsAsAssets .C 3 "Claims outstanding" ++
  tpLines reinsAsAssets .C 4 "Provision for bonuses and rebates" ++
  [lL .C 0 5 "Equalisation provision"] ++
  tpLines reinsAsAssets .C 6 "Other technical provisions" ++
  tpLines reinsAsAssets .D 0
    "Technical provisions for life-assurance policies where the investment risk is borne by the policyholders" ++
  [lL .E 0 1 "Provisions for pensions and similar obligations",
   lL .E 0 2 "Provisions for taxation",
   lL .E 0 3 "Other provisions",
   lL .F 0 0 "Deposits received from reinsurers",
   lL .G 1 0 "Creditors arising out of direct insurance operations",
   lL .G 2 0 "Creditors arising out of reinsurance operations",
   lL .G 3 0 "Debenture loans",
   lL .G 4 0 "Amounts owed to credit institutions",
   lL .G 5 0 "Other creditors, including tax and social security",
   lL .H 0 0 "Accruals and deferred income",
   lL .I 0 0 "Profit for the financial year"]

/-- Art. 6: the assets headings run from A to H (Da only by Art. 24(3)). -/
theorem asset_headings :
    ((assetLines false).map (·.heading)).eraseDups = [.A, .B, .C, .D, .E, .F, .G, .H] := by
  decide

/-- Art. 6: the liabilities headings run from A to I (Ba only by Art. 22). -/
theorem liability_headings :
    ((liabilityLines false false).map (·.heading)).eraseDups =
      [.A, .B, .C, .D, .E, .F, .G, .H, .I] := by
  decide

/-- Art. 6: 29 asset lines, 35 with item Da. -/
theorem asset_line_counts : (assetLines false).length = 29 ∧ (assetLines true).length = 35 := by
  decide

/-- Art. 24(3): moving the reinsurance amounts to Da removes six liabilities lines and adds six
asset lines (one per technical provision split, the equalisation provision having none). -/
theorem reinsurance_lines_match (f : Bool) :
    ((liabilityLines false f).filter (·.split == .reinsurance)).length = 6 ∧
    ((liabilityLines true f).filter (·.split == .reinsurance)).length = 0 ∧
    ((assetLines true).filter (·.heading == .Da)).length = 6 := by
  cases f <;> decide

/-- Art. 5 first indent: a balance-sheet asset line that may be combined (Arabic numeral, not a
technical provision; Art. 24(3) last sentence for Da). -/
def assetCombinable (l : Line AssetHeading) : Bool := l.arabic != 0 && l.heading != .Da

/-- Art. 5 first indent: a liabilities line that may be combined (Arabic numeral, not a technical
provision under C or D). -/
def liabilityCombinable (l : Line LiabilityHeading) : Bool :=
  l.arabic != 0 && l.heading != .C && l.heading != .D

/-- Art. 5 last sentence: combination only under rules laid down by the Member State. -/
def combinationAllowed (nationalRules combinable : Bool) : Bool := nationalRules && combinable

/-- Art. 5: technical provisions are never combined. -/
theorem tp_not_combinable (l : Line LiabilityHeading) (h : l.heading = .C ∨ l.heading = .D) :
    liabilityCombinable l = false := by
  rcases h with h | h <;> simp [liabilityCombinable, h]

/-- Art. 24(3) last sentence: Da items are never combined. -/
theorem da_not_combinable (l : Line AssetHeading) (h : l.heading = .Da) :
    assetCombinable l = false := by
  simp [assetCombinable, h]

/-- Art. 5: 13 asset lines (C(II)(1) to (4), C(III)(1) to (7), E(I)(1) and (2)) and 3
liabilities lines (E(1) to (3)) may be combined. -/
theorem combinable_counts (r f : Bool) :
    ((assetLines r).filter assetCombinable).length = 13 ∧
    ((liabilityLines r f).filter liabilityCombinable).length = 3 := by
  cases r <;> cases f <;> decide

/-- Art. 6, assets H, liabilities A(VI) and I: where national law places the result. -/
inductive ResultPlacement where
  /-- Liabilities A(VI), profit or loss for the financial year. -/
  | inCapitalAndReserves
  /-- A loss under assets H, a profit under liabilities I. -/
  | separateItems
  deriving Repr, DecidableEq

/-- Art. 6: the item showing a result (in cents). -/
def resultItem (p : ResultPlacement) (result : Int) : Sum AssetHeading LiabilityHeading :=
  match p with
  | .inCapitalAndReserves => .inr .A
  | .separateItems => if result < 0 then .inl .H else .inr .I

/-- Art. 6: a loss is never shown under liabilities I. -/
theorem loss_not_under_I (p : ResultPlacement) (r : Int) (h : r < 0) :
    resultItem p r ≠ .inr .I := by
  cases p <;> simp [resultItem, h]

/-- Arts. 9 to 17: kinds of asset and the item to which each belongs. -/
inductive AssetKind where
  /-- Art. 6, C(I). -/
  | landAndBuildings
  /-- Art. 6, C(II)(1). -/
  | affiliatedShares
  /-- Art. 6, C(II)(2). -/
  | affiliatedDebtOrLoan
  /-- Art. 6, C(II)(3). -/
  | participatingInterest
  /-- Art. 6, C(II)(4). -/
  | participationLinkedDebtOrLoan
  /-- Art. 6, C(III)(1). -/
  | variableYieldSecurity
  /-- Art. 9(1). -/
  | fixedIncomeSecurity
  /-- Art. 9(2): a security bearing a variable interest rate. -/
  | floatingRateSecurity
  /-- Art. 10. -/
  | investmentPoolShare
  /-- Art. 11: shown as a mortgage loan even if also secured by a policy. -/
  | mortgageLoan
  /-- Art. 11: a loan for which the policy is the main security (amount in the notes). -/
  | policyLoan
  /-- Art. 6, C(III)(5). -/
  | otherLoan
  /-- Art. 12: withdrawal subject to a time restriction. -/
  | timeDeposit
  /-- Art. 12: deposit with no time restriction, even if it bears interest. -/
  | sightDeposit
  /-- Art. 13. -/
  | otherInvestment
  /-- Art. 14: amounts deposited with or retained by ceding undertakings. -/
  | depositWithCedant
  /-- Art. 15: unit-linked or index-linked investments. -/
  | linkedInvestment
  /-- Art. 15: investments held for the members of a tontine. -/
  | tontineInvestment
  /-- Art. 6, F(III). -/
  | ownShares
  /-- Art. 16. -/
  | otherAsset
  /-- Art. 17: interest and rent earned but not yet receivable. -/
  | accruedInterestOrRent
  /-- Art. 18 and Art. 6, G(II). -/
  | deferredAcquisitionCosts
  deriving Repr, DecidableEq

/-- Arts. 9 to 18: the item (heading, Roman, Arabic) for each kind of asset. -/
def AssetKind.item : AssetKind → AssetHeading × Nat × Nat
  | .landAndBuildings => (.C, 1, 0)
  | .affiliatedShares => (.C, 2, 1)
  | .affiliatedDebtOrLoan => (.C, 2, 2)
  | .participatingInterest => (.C, 2, 3)
  | .participationLinkedDebtOrLoan => (.C, 2, 4)
  | .variableYieldSecurity => (.C, 3, 1)
  | .fixedIncomeSecurity | .floatingRateSecurity => (.C, 3, 2)
  | .investmentPoolShare => (.C, 3, 3)
  | .mortgageLoan => (.C, 3, 4)
  | .policyLoan | .otherLoan => (.C, 3, 5)
  | .timeDeposit => (.C, 3, 6)
  | .otherInvestment => (.C, 3, 7)
  | .depositWithCedant => (.C, 4, 0)
  | .linkedInvestment | .tontineInvestment => (.D, 0, 0)
  | .sightDeposit => (.F, 2, 0)
  | .ownShares => (.F, 3, 0)
  | .otherAsset => (.F, 4, 0)
  | .accruedInterestOrRent => (.G, 1, 0)
  | .deferredAcquisitionCosts => (.G, 2, 0)

/-- Arts. 9 to 18: every kind of asset lands on a line of the Art. 6 layout. -/
theorem assetKind_in_layout (r : Bool) (k : AssetKind) :
    k.item ∈ (assetLines r).map (fun l => (l.heading, l.roman, l.arabic)) := by
  cases r <;> cases k <;> decide

/-- Art. 11: policy loans are disclosed in the notes. -/
def AssetKind.amountInNotes : AssetKind → Bool
  | .policyLoan => true
  | _ => false

/-- Arts. 20 to 32 and 60(2)(b): kinds of liability and the item to which each belongs. -/
inductive LiabilityKind where
  /-- Art. 19. -/
  | equityCapital
  /-- Art. 6, A(II). -/
  | sharePremium
  /-- Art. 20: shown under A(III). -/
  | revaluationReserve
  /-- Art. 20: sub-items of A(IV). -/
  | otherReserve
  /-- Art. 21: repaid only after all other creditors on winding up or bankruptcy. -/
  | subordinated
  /-- Art. 22: funds not yet allocated to policyholders or shareholders. -/
  | unallocatedFunds
  /-- Art. 25. -/
  | unearnedPremiums
  /-- Art. 26. -/
  | unexpiredRisks
  /-- Art. 27. -/
  | lifeProvision
  /-- Art. 31 second paragraph: additional provisions for death risks, expenses, maturity
  benefits, guaranteed surrender values on linked policies. -/
  | linkedAdditionalProvision
  /-- Art. 28. -/
  | nonLifeClaimsOutstanding
  /-- Art. 60(2). -/
  | lifeClaimsOutstanding
  /-- Art. 29: bonuses and rebates not yet credited. -/
  | bonusesNotCredited
  /-- Art. 30(1). -/
  | equalisation
  /-- Art. 31 first paragraph. -/
  | linkedProvision
  /-- Art. 31 third paragraph. -/
  | tontineProvision
  /-- Art. 32. -/
  | depositFromReinsurer
  deriving Repr, DecidableEq

/-- Arts. 25, 26 and 60(2)(b): national options affecting liabilities items. -/
structure LiabilityOptions where
  /-- Art. 26 first paragraph and Art. 25: unexpired risks added to unearned premiums in C(1). -/
  unexpiredInC1 : Bool := false
  /-- Art. 25 first paragraph: life unearned premiums included in C(2). -/
  lifeUnearnedInC2 : Bool := false
  /-- Art. 60(2)(b): life claims shown in C(2). -/
  lifeClaimsInC2 : Bool := false
  deriving Repr, DecidableEq

/-- Arts. 19 to 32, 60(2)(b): the item for each kind of liability; `life` for unearned premiums
of life assurance. -/
def LiabilityKind.item (o : LiabilityOptions) (life : Bool) :
    LiabilityKind → LiabilityHeading × Nat × Nat
  | .equityCapital => (.A, 1, 0)
  | .sharePremium => (.A, 2, 0)
  | .revaluationReserve => (.A, 3, 0)
  | .otherReserve => (.A, 4, 0)
  | .subordinated => (.B, 0, 0)
  | .unallocatedFunds => (.Ba, 0, 0)
  | .unearnedPremiums => if life && o.lifeUnearnedInC2 then (.C, 0, 2) else (.C, 0, 1)
  | .unexpiredRisks => if o.unexpiredInC1 then (.C, 0, 1) else (.C, 0, 6)
  | .lifeProvision | .linkedAdditionalProvision => (.C, 0, 2)
  | .nonLifeClaimsOutstanding => (.C, 0, 3)
  | .lifeClaimsOutstanding => if o.lifeClaimsInC2 then (.C, 0, 2) else (.C, 0, 3)
  | .bonusesNotCredited => (.C, 0, 4)
  | .equalisation => (.C, 0, 5)
  | .linkedProvision | .tontineProvision => (.D, 0, 0)
  | .depositFromReinsurer => (.F, 0, 0)

/-- Arts. 19 to 32: every kind of liability lands on a line of the Art. 6 layout (with Ba). -/
theorem liabilityKind_in_layout (a b c life : Bool) (k : LiabilityKind) :
    (LiabilityKind.item ⟨a, b, c⟩ life k) ∈
      (liabilityLines false true).map (fun l => (l.heading, l.roman, l.arabic)) := by
  cases a <;> cases b <;> cases c <;> cases life <;> cases k <;> decide

/-- Art. 25 second paragraph: the label of item C(1). -/
def itemC1Label (unexpiredInC1 : Bool) : String :=
  if unexpiredInC1 then "Provision for unearned premiums and unexpired risks"
  else "Provision for unearned premiums"

/-- Art. 18: presentations of acquisition costs. -/
inductive DacPresentation where
  /-- Deferred as assets item G(II) (Art. 18(1)). -/
  | assetGII
  /-- Charged when incurred, deferral being prohibited by the Member State. -/
  | expensed
  /-- Deducted from unearned premiums (non-life, Art. 18(2)). -/
  | deductedFromUnearnedPremiums
  /-- Deducted by an actuarial method from mathematical reserves (life, Art. 18(2)). -/
  | deductedFromLifeProvision
  deriving Repr, DecidableEq

/-- Art. 18: the permitted presentations of acquisition costs. -/
def dacPresentations (deferralProhibited deductionPermitted life : Bool) : List DacPresentation :=
  (if deferralProhibited then [.expensed] else [.assetGII]) ++
  (if deductionPermitted then
    [if life then .deductedFromLifeProvision else .deductedFromUnearnedPremiums] else [])

/-- Art. 18(2): the deducted amounts are indicated in the notes. -/
def dacDeductionInNotes (p : DacPresentation) : Bool :=
  p == .deductedFromUnearnedPremiums || p == .deductedFromLifeProvision

/-- Art. 30: how amounts set aside to equalise loss ratios are shown. -/
inductive EqualisationPresentation where
  /-- Liabilities item C(5) (amounts set aside under legal or administrative requirements). -/
  | technicalProvisionC5
  /-- Reserves within Art. 20, disclosed in the notes (Art. 30(2)). -/
  | reserveDisclosedInNotes
  /-- Nothing set aside. -/
  | nothing
  deriving Repr, DecidableEq

/-- Art. 30: the equalisation provision holds only amounts required by law or administrative
rules. -/
def equalisationPresentation (legalRequirement reserveConstituted : Bool) :
    EqualisationPresentation :=
  if legalRequirement then .technicalProvisionC5
  else if reserveConstituted then .reserveDisclosedInNotes else .nothing

/-- Art. 30: without a legal or administrative requirement nothing goes to item C(5). -/
theorem equalisation_needs_requirement (r : Bool) :
    equalisationPresentation false r ≠ .technicalProvisionC5 := by
  cases r <;> simp [equalisationPresentation]

/-- Art. 7: Art. 14 of Directive 78/660/EEC (commitments by way of guarantee) does not apply to
commitments linked to insurance activities. -/
def art14Applies (insuranceCommitment : Bool) : Bool := !insuranceCommitment

/-- Arts. 8, 50 to 53: provisions of Directive 78/660/EEC whose application is restricted to
certain items. -/
inductive Rule78 where
  /-- Art. 15(3) (movements in fixed assets), Art. 8. -/
  | art15_3
  /-- Art. 33(1)(a), Art. 50(a). -/
  | art33_1a
  /-- Art. 33(1)(c), Art. 50(b). -/
  | art33_1c
  /-- Art. 35, Art. 51(a). -/
  | art35
  /-- Art. 35(1)(c)(aa), Art. 51(b). -/
  | art35_1c_aa
  /-- Art. 38, Art. 52. -/
  | art38
  /-- Art. 39, Art. 53. -/
  | art39
  deriving Repr, DecidableEq

/-- Arts. 8, 50 to 53: whether the rule applies to an assets item (heading, Roman numeral).
For Art. 50(b), item F(I) excludes stocks; for Art. 51(a), only fixed assets under F(I). -/
def Rule78.appliesTo : Rule78 → AssetHeading → Nat → Bool
  | .art15_3, .B, _ => true
  | .art15_3, .C, r => r == 1 || r == 2
  | .art33_1a, .F, r => r == 1
  | .art33_1c, .C, r => 1 ≤ r && r ≤ 4
  | .art33_1c, .F, r => r == 1 || r == 3
  | .art35, .B, _ => true
  | .art35, .C, _ => true
  | .art35, .F, r => r == 1
  | .art35_1c_aa, .C, r => 2 ≤ r && r ≤ 4
  | .art35_1c_aa, .F, r => r == 3
  | .art38, .F, r => r == 1
  | .art39, .E, r => 1 ≤ r && r ≤ 3
  | .art39, .F, r => r == 2
  | _, _, _ => false

/-- Art. 51(b): Art. 35(1)(c)(aa) of Directive 78/660/EEC never applies to land and buildings. -/
theorem art35_1c_aa_not_land : Rule78.art35_1c_aa.appliesTo .C 1 = false := by decide

/-! ## Profit and loss account layout (Arts. 5, 33, 34) -/

/-- Art. 34: the three parts of the profit and loss account. -/
inductive Account where
  /-- I. Technical account, non-life-insurance business. -/
  | nonLife
  /-- II. Technical account, life-assurance business. -/
  | life
  /-- III. Non-technical account. -/
  | nonTechnical
  deriving Repr, DecidableEq

/-- Art. 34: a line of the profit and loss account: part, number, "a" suffix (items 12a, 3a, 5a),
letter (0 none, 1 = (a), ...), double letter (0 none, 1 = (aa), 2 = (bb)), label. -/
structure PLLine where
  /-- Part I, II or III. -/
  account : Account
  /-- Item number. -/
  number : Nat
  /-- Suffix "a" (Arts. 22 and 44(2)). -/
  suffixA : Bool
  /-- Lower-case letter, 0 if none. -/
  letter : Nat
  /-- Double lower-case letter, 0 if none. -/
  sub : Nat
  /-- Label as in Art. 34. -/
  label : String
  deriving Repr

/-- Helper for Art. 34: a line. -/
def pL (a : Account) (n l s : Nat) (label : String) : PLLine := ⟨a, n, false, l, s, label⟩

/-- Art. 34, I: the non-life technical account. -/
def nonLifeLines : List PLLine :=
  [pL .nonLife 1 1 0 "Gross premiums written",
   pL .nonLife 1 2 0 "Outward reinsurance premiums",
   pL .nonLife 1 3 0 "Change in the gross provision for unearned premiums",
   pL .nonLife 1 4 0 "Change in the provision for unearned premiums, reinsurers' share",
   pL .nonLife 2 0 0 "Allocated investment return transferred from the non-technical account",
   pL .nonLife 3 0 0 "Other technical income, net of reinsurance",
   pL .nonLife 4 1 1 "Claims paid, gross amount",
   pL .nonLife 4 1 2 "Claims paid, reinsurers' share",
   pL .nonLife 4 2 1 "Change in the provision for claims, gross amount",
   pL .nonLife 4 2 2 "Change in the provision for claims, reinsurers' share",
   pL .nonLife 5 0 0 "Changes in other technical provisions, net of reinsurance",
   pL .nonLife 6 0 0 "Bonuses and rebates, net of reinsurance",
   pL .nonLife 7 1 0 "Acquisition costs",
   pL .nonLife 7 2 0 "Change in deferred acquisition costs",
   pL .nonLife 7 3 0 "Administrative expenses",
   pL .nonLife 7 4 0 "Reinsurance commissions and profit participation",
   pL .nonLife 8 0 0 "Other technical charges, net of reinsurance",
   pL .nonLife 9 0 0 "Change in the equalisation provision",
   pL .nonLife 10 0 0 "Sub-total (balance on the technical account for non-life-insurance business)"]

/-- Art. 34, II (with item 12a of Art. 22 when `fundOption`): the life technical account. -/
def lifeLines (fundOption : Bool) : List PLLine :=
  [pL .life 1 1 0 "Gross premiums written",
   pL .life 1 2 0 "Outward reinsurance premiums",
   pL .life 1 3 0 "Change in the provision for unearned premiums, net of reinsurance",
   pL .life 2 1 0 "Income from participating interests",
   pL .life 2 2 1 "Income from land and buildings",
   pL .life 2 2 2 "Income from other investments",
   pL .life 2 3 0 "Value re-adjustments on investments",
   pL .life 2 4 0 "Gains on the realisation of investments",
   pL .life 3 0 0 "Unrealised gains on investments",
   pL .life 4 0 0 "Other technical income, net of reinsurance",
   pL .life 5 1 1 "Claims paid, gross amount",
   pL .life 5 1 2 "Claims paid, reinsurers' share",
   pL .life 5 2 1 "Change in the provision for claims, gross amount",
   pL .life 5 2 2 "Change in the provision for claims, reinsurers' share",
   pL .life 6 1 1 "Life assurance provision, gross amount",
   pL .life 6 1 2 "Life assurance provision, reinsurers' share",
   pL .life 6 2 0 "Other technical provisions, net of reinsurance",
   pL .life 7 0 0 "Bonuses and rebates, net of reinsurance",
   pL .life 8 1 0 "Acquisition costs",
   pL .life 8 2 0 "Change in deferred acquisition costs",
   pL .life 8 3 0 "Administrative expenses",
   pL .life 8 4 0 "Reinsurance commissions and profit participation",
   pL .life 9 1 0 "Investment management charges, including interest",
   pL .life 9 2 0 "Value adjustments on investments",
   pL .life 9 3 0 "Losses on the realisation of investments",
   pL .life 10 0 0 "Unrealised losses on investments",
   pL .life 11 0 0 "Other technical charges, net of reinsurance",
   pL .life 12 0 0 "Allocated investment return transferred to the non-technical account"] ++
  (if fundOption then
    [⟨.life, 12, true, 0, 0, "Transfers to or from the fund for future appropriations"⟩]
   else []) ++
  [pL .life 13 0 0 "Sub-total (balance on the technical account, life-assurance business)"]

/-- Art. 34, III (with items 3a and 5a of Art. 44(2) when `unrealisedOption`): the non-technical
account. -/
def nonTechnicalLines (unrealisedOption : Bool) : List PLLine :=
  [pL .nonTechnical 1 0 0 "Balance on the technical account, non-life-insurance business",
   pL .nonTechnical 2 0 0 "Balance on the technical account, life-assurance business",
   pL .nonTechnical 3 1 0 "Income from participating interests",
   pL .nonTechnical 3 2 1 "Income from land and buildings",
   pL .nonTechnical 3 2 2 "Income from other investments",
   pL .nonTechnical 3 3 0 "Value re-adjustments on investments",
   pL .nonTechnical 3 4 0 "Gains on the realisation of investments"] ++
  (if unrealisedOption then
    [⟨.nonTechnical, 3, true, 0, 0, "Unrealised gains on investments"⟩] else []) ++
  [pL .nonTechnical 4 0 0 "Allocated investment return transferred from the life-assurance technical account",
   pL .nonTechnical 5 1 0 "Investment management charges, including interest",
   pL .nonTechnical 5 2 0 "Value adjustments on investments",
   pL .nonTechnical 5 3 0 "Losses on the realisation of investments"] ++
  (if unrealisedOption then
    [⟨.nonTechnical, 5, true, 0, 0, "Unrealised losses on investments"⟩] else []) ++
  [pL .nonTechnical 6 0 0 "Allocated investment return transferred to the non-life-insurance technical account",
   pL .nonTechnical 7 0 0 "Other income",
   pL .nonTechnical 8 0 0 "Other charges, including value adjustments",
   pL .nonTechnical 9 0 0 "Tax on profit or loss on ordinary activities",
   pL .nonTechnical 10 0 0 "Profit or loss on ordinary activities after tax",
   pL .nonTechnical 11 0 0 "Extraordinary income",
   pL .nonTechnical 12 0 0 "Extraordinary charges",
   pL .nonTechnical 13 0 0 "Extraordinary profit or loss",
   pL .nonTechnical 14 0 0 "Tax on extraordinary profit or loss",
   pL .nonTechnical 15 0 0 "Other taxes not shown under the preceding items",
   pL .nonTechnical 16 0 0 "Profit or loss for the financial year"]

/-- Art. 34: the whole profit and loss account. -/
def plLines (fundOption unrealisedOption : Bool) : List PLLine :=
  nonLifeLines ++ lifeLines fundOption ++ nonTechnicalLines unrealisedOption

/-- Art. 34: 19, 29 and 22 lines in the three parts (70 lines, 73 with every option). -/
theorem pl_line_counts :
    nonLifeLines.length = 19 ∧ (lifeLines false).length = 29 ∧
    (nonTechnicalLines false).length = 22 ∧ (plLines true true).length = 73 := by
  decide

/-- Art. 5 second indent: a profit and loss line that may be combined (preceded by a lower-case
letter, other than items I(1), I(4), II(1), II(5) and II(6)). -/
def plCombinable (l : PLLine) : Bool :=
  l.letter != 0 &&
  !(l.account == .nonLife && (l.number == 1 || l.number == 4)) &&
  !(l.account == .life && (l.number == 1 || l.number == 5 || l.number == 6))

/-- Art. 5: 24 profit and loss lines may be combined (I(7), II(2), (8), (9), III(3), (5)),
whatever the options. -/
theorem pl_combinable_count (f u : Bool) : ((plLines f u).filter plCombinable).length = 24 := by
  cases f <;> cases u <;> decide

/-- Art. 33: classes of business. -/
inductive BusinessClass where
  /-- Direct insurance within Directive 73/239/EEC. -/
  | directNonLife
  /-- Direct insurance within Directive 79/267/EEC. -/
  | directLife
  /-- Corresponding reinsurance of non-life classes. -/
  | reinsuranceNonLife
  /-- Corresponding reinsurance of life classes. -/
  | reinsuranceLife
  deriving Repr, DecidableEq

/-- Art. 33(2) to (4): the technical account for a class. `option` is the Member State choice of
Art. 33(4); `writesReinsurance`, `writesDirectLife` describe the undertaking. -/
def technicalAccountFor (option writesReinsurance writesDirectLife : Bool) (c : BusinessClass) :
    Account :=
  if option && writesReinsurance && !writesDirectLife then .nonLife
  else match c with
    | .directNonLife | .reinsuranceNonLife => .nonLife
    | .directLife | .reinsuranceLife => .life

/-- Art. 33(3): direct life business always uses the life technical account (Art. 33(4) cannot
reach an undertaking writing it). -/
theorem directLife_in_life (o r : Bool) :
    technicalAccountFor o r true .directLife = .life := by
  cases o <;> cases r <;> rfl

/-! ## Profit and loss computation (Arts. 34 to 43) -/

/-- Art. 34, I: the amounts of the non-life technical account in cents (sign conventions in the
module docstring). Item I(2) is a parameter of `balance`. -/
structure NonLifeAccount where
  /-- I(1)(a), Art. 35. -/
  grossPremiumsWritten : Int := 0
  /-- I(1)(b) (-), Art. 36. -/
  outwardReinsurancePremiums : Int := 0
  /-- I(1)(c) (+ / -). -/
  changeGrossUnearned : Int := 0
  /-- I(1)(d) (+ / -). -/
  changeUnearnedReinsurersShare : Int := 0
  /-- I(3). -/
  otherTechnicalIncome : Int := 0
  /-- I(4)(a)(aa), Art. 38. -/
  claimsPaidGross : Int := 0
  /-- I(4)(a)(bb) (-). -/
  claimsPaidReinsurersShare : Int := 0
  /-- I(4)(b)(aa). -/
  changeClaimsGross : Int := 0
  /-- I(4)(b)(bb) (-). -/
  changeClaimsReinsurersShare : Int := 0
  /-- I(5) (+ / -). -/
  changeOtherTechnicalProvisions : Int := 0
  /-- I(6), Art. 39. -/
  bonusesAndRebates : Int := 0
  /-- I(7)(a), Art. 40. -/
  acquisitionCosts : Int := 0
  /-- I(7)(b) (+ / -). -/
  changeDeferredAcquisitionCosts : Int := 0
  /-- I(7)(c), Art. 41. -/
  administrativeExpenses : Int := 0
  /-- I(7)(d) (-). -/
  reinsuranceCommissions : Int := 0
  /-- I(8). -/
  otherTechnicalCharges : Int := 0
  /-- I(9) (+ / -). -/
  changeEqualisation : Int := 0
  deriving Repr, DecidableEq

/-- Art. 34, I(1): earned premiums, net of reinsurance. -/
def NonLifeAccount.earnedPremiums (a : NonLifeAccount) : Int :=
  a.grossPremiumsWritten - a.outwardReinsurancePremiums + a.changeGrossUnearned +
    a.changeUnearnedReinsurersShare

/-- Art. 34, I(4): claims incurred, net of reinsurance. -/
def NonLifeAccount.claimsIncurred (a : NonLifeAccount) : Int :=
  a.claimsPaidGross - a.claimsPaidReinsurersShare + a.changeClaimsGross -
    a.changeClaimsReinsurersShare

/-- Art. 34, I(7): net operating expenses. -/
def NonLifeAccount.netOperatingExpenses (a : NonLifeAccount) : Int :=
  a.acquisitionCosts + a.changeDeferredAcquisitionCosts + a.administrativeExpenses -
    a.reinsuranceCommissions

/-- Art. 34, I(10): balance on the non-life technical account; `allocated` is item I(2). -/
def NonLifeAccount.balance (a : NonLifeAccount) (allocated : Int) : Int :=
  a.earnedPremiums + allocated + a.otherTechnicalIncome - a.claimsIncurred +
    a.changeOtherTechnicalProvisions - a.bonusesAndRebates - a.netOperatingExpenses -
    a.otherTechnicalCharges + a.changeEqualisation

/-- Art. 34, II: the amounts of the life technical account in cents. Item II(12) is a parameter
of `balance`. -/
structure LifeAccount where
  /-- II(1)(a), Art. 35. -/
  grossPremiumsWritten : Int := 0
  /-- II(1)(b) (-), Art. 36. -/
  outwardReinsurancePremiums : Int := 0
  /-- II(1)(c) (+ / -), Art. 37. -/
  changeUnearnedNet : Int := 0
  /-- II(2)(a) to (d), Art. 42. -/
  investmentIncome : Int := 0
  /-- II(3), Art. 44(1). -/
  unrealisedGains : Int := 0
  /-- II(4). -/
  otherTechnicalIncome : Int := 0
  /-- II(5)(a)(aa), Art. 38. -/
  claimsPaidGross : Int := 0
  /-- II(5)(a)(bb) (-). -/
  claimsPaidReinsurersShare : Int := 0
  /-- II(5)(b)(aa). -/
  changeClaimsGross : Int := 0
  /-- II(5)(b)(bb) (-). -/
  changeClaimsReinsurersShare : Int := 0
  /-- II(6)(a)(aa) (+ / -). -/
  changeLifeProvisionGross : Int := 0
  /-- II(6)(a)(bb) (-). -/
  changeLifeProvisionReinsurersShare : Int := 0
  /-- II(6)(b) (+ / -). -/
  changeOtherTechnicalProvisions : Int := 0
  /-- II(7), Art. 39. -/
  bonusesAndRebates : Int := 0
  /-- II(8)(a), Art. 40. -/
  acquisitionCosts : Int := 0
  /-- II(8)(b) (+ / -). -/
  changeDeferredAcquisitionCosts : Int := 0
  /-- II(8)(c), Art. 41. -/
  administrativeExpenses : Int := 0
  /-- II(8)(d) (-). -/
  reinsuranceCommissions : Int := 0
  /-- II(9), Art. 42. -/
  investmentCharges : Int := 0
  /-- II(10), Art. 44(1). -/
  unrealisedLosses : Int := 0
  /-- II(11). -/
  otherTechnicalCharges : Int := 0
  /-- II(12a) (+ / -), Art. 22: transfers to or from the fund for future appropriations. -/
  fundTransfers : Int := 0
  deriving Repr, DecidableEq

/-- Art. 34, II(1): earned premiums, net of reinsurance. -/
def LifeAccount.earnedPremiums (a : LifeAccount) : Int :=
  a.grossPremiumsWritten - a.outwardReinsurancePremiums + a.changeUnearnedNet

/-- Art. 34, II(5): claims incurred, net of reinsurance. -/
def LifeAccount.claimsIncurred (a : LifeAccount) : Int :=
  a.claimsPaidGross - a.claimsPaidReinsurersShare + a.changeClaimsGross -
    a.changeClaimsReinsurersShare

/-- Art. 34, II(6): change in other technical provisions, net of reinsurance. -/
def LifeAccount.changeTechnicalProvisions (a : LifeAccount) : Int :=
  a.changeLifeProvisionGross - a.changeLifeProvisionReinsurersShare +
    a.changeOtherTechnicalProvisions

/-- Art. 34, II(8): net operating expenses. -/
def LifeAccount.netOperatingExpenses (a : LifeAccount) : Int :=
  a.acquisitionCosts + a.changeDeferredAcquisitionCosts + a.administrativeExpenses -
    a.reinsuranceCommissions

/-- Art. 34, II(13): balance on the life technical account; `allocatedOut` is item II(12). -/
def LifeAccount.balance (a : LifeAccount) (allocatedOut : Int) : Int :=
  a.earnedPremiums + a.investmentIncome + a.unrealisedGains + a.otherTechnicalIncome -
    a.claimsIncurred + a.changeTechnicalProvisions - a.bonusesAndRebates -
    a.netOperatingExpenses - a.investmentCharges - a.unrealisedLosses -
    a.otherTechnicalCharges - allocatedOut + a.fundTransfers

/-- Art. 34, III: the amounts of the non-technical account in cents. Items III(1), (2), (4) and
(6) come from the technical accounts. -/
structure NonTechnicalAccount where
  /-- III(3), Art. 42(1). -/
  investmentIncome : Int := 0
  /-- III(3a), Art. 44(2). -/
  unrealisedGains : Int := 0
  /-- III(5), Art. 42(1). -/
  investmentCharges : Int := 0
  /-- III(5a), Art. 44(2). -/
  unrealisedLosses : Int := 0
  /-- III(7). -/
  otherIncome : Int := 0
  /-- III(8). -/
  otherCharges : Int := 0
  /-- III(9). -/
  taxOnOrdinary : Int := 0
  /-- III(11). -/
  extraordinaryIncome : Int := 0
  /-- III(12). -/
  extraordinaryCharges : Int := 0
  /-- III(14). -/
  taxOnExtraordinary : Int := 0
  /-- III(15). -/
  otherTaxes : Int := 0
  deriving Repr, DecidableEq

/-- Art. 34: a full profit and loss account. -/
structure ProfitAndLoss where
  /-- Part I. -/
  nonLife : NonLifeAccount := {}
  /-- Part II. -/
  life : LifeAccount := {}
  /-- Part III. -/
  nonTechnical : NonTechnicalAccount := {}
  deriving Repr, DecidableEq

/-- Art. 34, III(10): profit or loss on ordinary activities after tax. `toNonLife` is the
allocated return of III(6) = I(2), `fromLife` that of II(12) = III(4) (Art. 43). -/
def ProfitAndLoss.ordinaryAfterTax (p : ProfitAndLoss) (toNonLife fromLife : Int) : Int :=
  p.nonLife.balance toNonLife + p.life.balance fromLife + p.nonTechnical.investmentIncome +
    p.nonTechnical.unrealisedGains + fromLife - p.nonTechnical.investmentCharges -
    p.nonTechnical.unrealisedLosses - toNonLife + p.nonTechnical.otherIncome -
    p.nonTechnical.otherCharges - p.nonTechnical.taxOnOrdinary

/-- Art. 34, III(13): extraordinary profit or loss. -/
def ProfitAndLoss.extraordinary (p : ProfitAndLoss) : Int :=
  p.nonTechnical.extraordinaryIncome - p.nonTechnical.extraordinaryCharges

/-- Art. 34, III(16): profit or loss for the financial year. -/
def ProfitAndLoss.profitOrLoss (p : ProfitAndLoss) (toNonLife fromLife : Int) : Int :=
  p.ordinaryAfterTax toNonLife fromLife + p.extraordinary - p.nonTechnical.taxOnExtraordinary -
    p.nonTechnical.otherTaxes

/-- Art. 43(1) and (2): the allocated investment return transfers do not change the profit or loss
for the financial year. -/
theorem allocation_neutral (p : ProfitAndLoss) (t u : Int) :
    p.profitOrLoss t u = p.profitOrLoss 0 0 := by
  simp only [ProfitAndLoss.profitOrLoss, ProfitAndLoss.ordinaryAfterTax, NonLifeAccount.balance,
    LifeAccount.balance]
  omega

/-- Art. 43(1): the transfer is added to item I(2), so it moves the non-life balance one for one. -/
theorem allocation_moves_nonLife (a : NonLifeAccount) (t : Int) :
    a.balance t = a.balance 0 + t := by
  simp only [NonLifeAccount.balance]; omega

/-- Art. 35: the components of gross premiums written, in cents. -/
structure PremiumComponents where
  /-- Amounts due in the year on contracts, points (i) to (iv), as invoiced. -/
  amountsDue : Int := 0
  /-- Taxes or charges levied with premiums (excluded, last sentence). -/
  taxesLevied : Int := 0
  /-- Point (v): reinsurance premiums due from ceding and retroceding undertakings. -/
  reinsuranceAccepted : Int := 0
  /-- Point (v): portfolio entries. -/
  portfolioEntries : Int := 0
  /-- Portfolio withdrawals credited to ceding and retroceding undertakings (deducted). -/
  portfolioWithdrawals : Int := 0
  /-- Cancellations (deducted). -/
  cancellations : Int := 0
  deriving Repr, DecidableEq

/-- Art. 35: gross premiums written. -/
def PremiumComponents.grossPremiumsWritten (c : PremiumComponents) : Int :=
  c.amountsDue - c.taxesLevied + c.reinsuranceAccepted + c.portfolioEntries -
    c.portfolioWithdrawals - c.cancellations

/-- Art. 36: outward reinsurance premiums, plus portfolio entries payable, less portfolio
withdrawals receivable. -/
def outwardReinsurancePremiums (premiums entriesPayable withdrawalsReceivable : Int) : Int :=
  premiums + entriesPayable - withdrawalsReceivable

/-- Art. 38(1): claims incurred: payments plus the closing provision less the opening provision,
less subrogation and salvage recoveries. -/
def claimsIncurred (payments closingProvision openingProvision recoveries : Int) : Int :=
  payments + closingProvision - openingProvision - recoveries

/-- Art. 38(2): the run-off difference on claims of previous years (disclosed when material). -/
def runOffDifference (openingPriorYears paymentsPriorYears closingPriorYears : Int) : Int :=
  openingPriorYears - (paymentsPriorYears + closingPriorYears)

/-- Art. 42: lines of business. -/
inductive Business where
  | nonLifeOnly | lifeOnly | composite
  deriving Repr, DecidableEq

/-- Art. 42(1) to (3): where investment income and charges are disclosed; `directlyLife` when they
are directly connected with the life business. -/
def investmentIncomeAccount (b : Business) (directlyLife : Bool) : Account :=
  match b with
  | .nonLifeOnly => .nonTechnical
  | .lifeOnly => .life
  | .composite => if directlyLife then .life else .nonTechnical

/-- Art. 67: in consolidated accounts the Member State may put all investment income and charges
in the non-technical account. -/
def consolidatedInvestmentAccount (option : Bool) (b : Business) (directlyLife : Bool) : Account :=
  if option then .nonTechnical else investmentIncomeAccount b directlyLife

/-- Art. 42(1): non-life investment income never goes to a technical account (Art. 42(4) apart). -/
theorem nonLife_investment_nonTechnical (d : Bool) :
    investmentIncomeAccount .nonLifeOnly d = .nonTechnical := rfl

/-- Art. 44(1): unrealised gains and losses through items II(3), (10): always for assets under D,
otherwise if the Member State permits. -/
def unrealisedInLifeAccount (msPermits : Bool) (h : AssetHeading) : Bool := h == .D || msPermits

/-- Art. 44(2): items III(3a) and (5a) for non-life, only where current value applies to C. -/
def unrealisedInNonTechnical (currentValueForC msPermits : Bool) : Bool :=
  currentValueForC && msPermits

/-- Art. 37: where the Member State requires or permits it, the change in life unearned premiums
is included in the change in the life assurance provision (item II(6)(a)) instead of II(1)(c). -/
def lifeUnearnedChangeItem (option : Bool) : Nat × Nat := if option then (6, 1) else (1, 3)

/-! ## Valuation (Arts. 45 to 55) -/

/-- Arts. 45, 46, 46a: bases of valuation of investments. -/
inductive Basis where
  | purchasePrice | currentValue | fairValue
  deriving Repr, DecidableEq

/-- Art. 46(1): the Member State choice for investments under C. -/
inductive CurrentValueChoice where
  | purchasePriceOnly | permitCurrentValue | requireCurrentValue
  deriving Repr, DecidableEq

/-- Arts. 45, 46(1), (2) and 46a(2): the permitted bases for an investment under C (`underD`
false) or D, valued under Section 7a of Directive 78/660/EEC (`section7a`) or not. -/
def permittedBases (ms : CurrentValueChoice) (underD section7a : Bool) : List Basis :=
  if underD then (if section7a then [.fairValue] else [.currentValue])
  else if section7a then [.purchasePrice, .fairValue]
  else match ms with
    | .purchasePriceOnly => [.purchasePrice]
    | .permitCurrentValue => [.purchasePrice, .currentValue]
    | .requireCurrentValue => [.currentValue]

/-- Art. 46(2) and 46a(2): investments under D are never at purchase price. -/
theorem d_not_purchasePrice (ms : CurrentValueChoice) (s : Bool) :
    Basis.purchasePrice ∉ permittedBases ms true s := by
  cases s <;> simp [permittedBases]

/-- Art. 45: without a national option, investments under C are at purchase price. -/
theorem c_default_purchasePrice : permittedBases .purchasePriceOnly false false = [.purchasePrice] :=
  rfl

/-- Art. 46(3), (4) and 46a(3), (4): the value disclosed in the notes. -/
def disclosedInNotes (section7a : Bool) : Basis → Basis
  | .purchasePrice => if section7a then .fairValue else .currentValue
  | .currentValue | .fairValue => .purchasePrice

/-- Arts. 46(3), (4) and 46a(3), (4): the notes always give the other value. -/
theorem disclosed_ne (s : Bool) (b : Basis) : disclosedInNotes s b ≠ b := by
  cases s <;> cases b <;> simp [disclosedInNotes]

/-- Art. 46(5) and 46a(5): one method for all investments in an Arabic-numeral item or C(I),
unless the Member State permits derogations. -/
def uniformMethod (derogation : Bool) (methods : List Basis) : Bool :=
  derogation || match methods with
    | [] => true
    | b :: bs => bs.all (· == b)

/-- Art. 70(1) as used by Art. 46(3): the date before which Member States had to comply. -/
def complianceDate : Date := ⟨1994, 1, 1⟩

/-- Art. 46(3) second subparagraph: last date for first disclosing current value, five years for
C(I), three years for other investments. -/
def currentValueDisclosureDeadline (landAndBuildings : Bool) : Date :=
  complianceDate.addMonths (if landAndBuildings then 60 else 36)

/-- Art. 48(2) and (3): the quote used for market value: that of the balance-sheet date or of the
last trading day before it (quotes are (trading day, price in cents)). -/
def lastQuote (bs : Date) : List (Date × Nat) → Option (Date × Nat)
  | [] => none
  | q :: qs =>
    match lastQuote bs qs with
    | none => if q.1.toDays ≤ bs.toDays then some q else none
    | some r => if q.1.toDays ≤ bs.toDays ∧ r.1.toDays < q.1.toDays then some q else some r

/-- Art. 48(2): the quote is never taken after the balance-sheet date. -/
theorem lastQuote_le (bs : Date) (qs : List (Date × Nat)) :
    ∀ r, lastQuote bs qs = some r → r.1.toDays ≤ bs.toDays := by
  induction qs with
  | nil => intro r h; simp [lastQuote] at h
  | cons q qs ih =>
    intro r h
    cases hq : lastQuote bs qs with
    | none =>
      simp only [lastQuote, hq] at h
      by_cases hc : q.1.toDays ≤ bs.toDays
      · simp only [hc, ↓reduceIte, Option.some.injEq] at h
        subst h
        exact hc
      · simp only [hc, ↓reduceIte, reduceCtorEq] at h
    | some r' =>
      simp only [lastQuote, hq] at h
      by_cases hc : q.1.toDays ≤ bs.toDays ∧ r'.1.toDays < q.1.toDays
      · simp only [hc, and_self, ↓reduceIte, Option.some.injEq] at h
        subst h
        exact hc.1
      · simp only [hc, ↓reduceIte, Option.some.injEq] at h
        subst h
        exact ih r' hq

/-- Art. 48(4) and 49(5): market value less actual or estimated realisation costs when sold or to
be sold within the short term. -/
def netMarketValue (price realisationCosts : Nat) (soonSold : Bool) : Nat :=
  if soonSold then price - realisationCosts else price

/-- Art. 48(1) to (5): current value of an investment other than land and buildings: the last
quote, otherwise (no market, Art. 48(5)) the prudent realisable value. -/
def currentValueOther (bs : Date) (quotes : List (Date × Nat)) (prudentRealisable : Nat)
    (realisationCosts : Nat) (soonSold : Bool) : Nat :=
  match lastQuote bs quotes with
  | some q => netMarketValue q.2 realisationCosts soonSold
  | none => prudentRealisable

/-- Art. 49(3): the separate valuation of each land and buildings item is at least every five
years. -/
def landValuationUpToDate (lastValuation bs : Date) : Bool := decide (bs ≤ lastValuation.addMonths 60)

/-- Art. 49(3), (4): events in the life of a land and buildings item. -/
inductive LandEvent where
  /-- A new determination of market value under Art. 49(2) and (3). -/
  | newValuation (marketValue : Nat)
  /-- A diminution since the preceding valuation (Art. 49(4)). -/
  | diminution (lowerValue : Nat)
  deriving Repr, DecidableEq

/-- Art. 49(4): whether the event is a diminution. -/
def LandEvent.isDiminution : LandEvent → Bool
  | .diminution _ => true
  | .newValuation _ => false

/-- Art. 49(4): the carried value after an event; a diminution lowers it, only a new valuation
can raise it. -/
def landStep (carrying : Nat) : LandEvent → Nat
  | .newValuation v => v
  | .diminution v => min carrying v

/-- Art. 49(4): the carried value after a sequence of events. -/
def landHistory (start : Nat) (evs : List LandEvent) : Nat := evs.foldl landStep start

/-- Art. 49(4): without a new valuation the lower value is never increased. -/
theorem landHistory_le (start : Nat) (evs : List LandEvent)
    (h : ∀ e ∈ evs, e.isDiminution = true) : landHistory start evs ≤ start := by
  induction evs generalizing start with
  | nil => simp [landHistory]
  | cons e es ih =>
    have he : e.isDiminution = true := h e (by simp)
    have hrest : ∀ x ∈ es, x.isDiminution = true := fun x hx => h x (by simp [hx])
    cases e with
    | newValuation v => simp [LandEvent.isDiminution] at he
    | diminution v =>
      have h1 := ih (landStep start (.diminution v)) hrest
      have h2 : landStep start (.diminution v) ≤ start := Nat.min_le_left _ _
      unfold landHistory at h1 ⊢
      simp only [List.foldl_cons]
      omega

/-- Art. 49(1), (5), (6): current value of land and buildings: the market value (net of
realisation costs when sold soon), or the purchase price or production cost when it cannot be
determined. -/
def landCurrentValue (market : Option Nat) (purchasePrice realisationCosts : Nat)
    (soonSold : Bool) : Nat :=
  match market with
  | some v => netMarketValue v realisationCosts soonSold
  | none => purchasePrice

/-- Art. 55(1)(b), (c): straight-line write-off or release of the difference between purchase
price and amount repayable at maturity over `total` years, after `elapsed` years. -/
def amortised (price redemption total elapsed : Nat) : Nat :=
  if redemption ≤ price then price - (price - redemption) * elapsed / total
  else price + (redemption - price) * elapsed / total

/-- Art. 55(1)(b): the difference is completely written off when the securities are repaid. -/
theorem amortised_at_maturity (p r t : Nat) (ht : 0 < t) : amortised p r t t = r := by
  unfold amortised
  split
  · rw [Nat.mul_div_cancel _ ht]; omega
  · rw [Nat.mul_div_cancel _ ht]; omega

/-- Art. 55(1)(b): while written off, a premium security stays between its redemption amount and
its purchase price. -/
theorem amortised_between (p r t e : Nat) (h : r ≤ p) (he : e ≤ t) :
    r ≤ amortised p r t e ∧ amortised p r t e ≤ p := by
  unfold amortised
  simp only [h, ↓reduceIte]
  have hd : (p - r) * e / t ≤ p - r := by
    rcases Nat.eq_zero_or_pos t with h0 | h0
    · subst h0; simp
    · calc (p - r) * e / t ≤ (p - r) * t / t := Nat.div_le_div_right (Nat.mul_le_mul_left _ he)
        _ = p - r := Nat.mul_div_cancel _ h0
  generalize (p - r) * e / t = x at hd ⊢
  omega

/-- Art. 55(1): national choices for debt securities not valued at market value. -/
structure DebtOptions where
  /-- Art. 55(1)(a) second sentence: shown at the amount repayable at maturity. -/
  atRepayable : Bool := false
  /-- Art. 55(1)(b), (c): the difference written off or released in instalments. -/
  instalments : Bool := false
  deriving Repr, DecidableEq

/-- Art. 55(1): the balance-sheet value of a debt security under C(II) or C(III) not valued at
market value, `elapsed` of `total` years to maturity. -/
def debtBookValue (o : DebtOptions) (price redemption total elapsed : Nat) : Nat :=
  if o.atRepayable then redemption
  else if o.instalments then amortised price redemption total elapsed
  else if redemption ≤ price then redemption
  else price

/-- Art. 55(1)(b): without instalments, a premium is charged at once. -/
theorem premium_charged_at_once (p r t e : Nat) (h : r ≤ p) :
    debtBookValue {} p r t e = r := by
  simp [debtBookValue, h]

/-- Art. 51 second paragraph: the Member State may require transferable securities to be shown at
the lower value attributed to them at the balance-sheet date. -/
def securityValue (lowerValueRule : Bool) (bookValue lowerValue : Nat) : Nat :=
  if lowerValueRule then min bookValue lowerValue else bookValue

/-! ## Technical provisions (Arts. 24 to 31, 56 to 62) -/

/-- Art. 56: technical provisions sufficient to meet the liabilities reasonably foreseeable. -/
def provisionsSufficient (provisions foreseeableLiabilities : Nat) : Bool :=
  decide (foreseeableLiabilities ≤ provisions)

/-- Arts. 25 and 57(1): the unearned part of a premium, pro rata temporis, for a contract covering
`start` to `finish` at balance-sheet date `bs`. Art. 54: also the deferred acquisition costs. -/
def proRata (amount : Nat) (start finish bs : Date) : Nat :=
  if finish.toDays - start.toDays = 0 then 0
  else amount * min (finish.toDays - bs.toDays) (finish.toDays - start.toDays) /
    (finish.toDays - start.toDays)

/-- Art. 25: the unearned part never exceeds the premium. -/
theorem proRata_le (a : Nat) (s f b : Date) : proRata a s f b ≤ a := by
  unfold proRata
  split
  · exact Nat.zero_le _
  · apply Nat.div_le_of_le_mul
    calc a * min (f.toDays - b.toDays) (f.toDays - s.toDays)
        ≤ a * (f.toDays - s.toDays) := Nat.mul_le_mul_left a (Nat.min_le_right _ _)
      _ = (f.toDays - s.toDays) * a := Nat.mul_comm _ _

/-- Art. 57: the provision for unearned premiums of a contract; `temporalCorrelation` false where
the pattern of risk over time differs (Art. 57(2)), when pro rata is not appropriate (`none`). -/
def unearnedPremiums (temporalCorrelation : Bool) (premium : Nat) (start finish bs : Date) :
    Option Nat :=
  if temporalCorrelation then some (proRata premium start finish bs) else none

/-- Art. 58: the provision for unexpired risks: expected claims and administrative expenses after
the year end, in so far as they exceed unearned premiums and premiums receivable. -/
def unexpiredRisks (expectedCosts unearned receivable : Nat) : Nat :=
  expectedCosts - (unearned + receivable)

/-- Art. 58: with the provision for unexpired risks the expected costs are covered. -/
theorem unexpired_covers (e u r : Nat) : e ≤ u + r + unexpiredRisks e u r := by
  unfold unexpiredRisks; omega

/-- Art. 27: life assurance provision: actuarial value of liabilities (bonuses declared included)
less the actuarial value of future premiums, in cents. -/
def lifeAssuranceProvision (liabilities futurePremiums : Int) : Int := liabilities - futurePremiums

/-- Art. 28 and Art. 60(1): estimates for the non-life provision for claims outstanding. -/
structure ClaimsEstimate where
  /-- Art. 60(1)(a): ultimate cost of reported claims, case by case or statistically. -/
  reportedUltimate : Nat
  /-- Art. 60(1)(b): claims incurred but not reported. -/
  incurredNotReported : Nat
  /-- Art. 60(1)(c): settlement costs, whatever their origin. -/
  settlementCosts : Nat
  /-- Art. 28: amounts already paid. -/
  paid : Nat
  /-- Art. 60(1)(d): subrogation and salvage recoveries, estimated prudently. -/
  recoveries : Nat
  deriving Repr, DecidableEq

/-- Arts. 28 and 60(1): the provision for claims outstanding; `recoveriesAsAssets` under the
Art. 60(1)(e) option. -/
def claimsOutstanding (recoveriesAsAssets : Bool) (c : ClaimsEstimate) : Nat :=
  let gross := c.reportedUltimate + c.incurredNotReported + c.settlementCosts - c.paid
  match recoveriesAsAssets with
  | true => gross
  | false => gross - c.recoveries

/-- Art. 60(1)(e): showing recoveries as assets never lowers the provision. -/
theorem recoveries_asset_ge (c : ClaimsEstimate) :
    claimsOutstanding false c ≤ claimsOutstanding true c := by
  simp only [claimsOutstanding]; omega

/-- Art. 60(2)(a): the life provision for claims: sums due to beneficiaries plus settlement costs,
including claims incurred but not reported. -/
def lifeClaimsProvision (sumsDue settlementCosts incurredNotReported : Nat) : Nat :=
  sumsDue + settlementCosts + incurredNotReported

/-- Art. 60(1)(g): a proposed explicit discounting of claims provisions. -/
structure DiscountCase where
  /-- The accounting date. -/
  accountingDate : Date
  /-- Point (i): the expected average date of settlement. -/
  expectedSettlement : Date
  /-- Point (ii): recognised prudential basis, advance notification of method changes. -/
  prudentialBasis : Bool
  /-- Point (iii): all factors that could increase the cost taken into account. -/
  allCostFactors : Bool
  /-- Point (iv): adequate data for a reliable model of settlement rates. -/
  adequateData : Bool
  /-- Point (v): the rate used, in basis points. -/
  rateBp : Nat
  /-- Point (v): prudent estimate of the investment income on the assets, basis points. -/
  prudentEstimateBp : Nat
  /-- Point (v), first indent: investment income over the preceding five years, basis points. -/
  fiveYearIncomeBp : Nat
  /-- Point (v), second indent: investment income in the year before the balance-sheet date. -/
  lastYearIncomeBp : Nat
  deriving Repr, DecidableEq

/-- Art. 60(1)(g)(i): expected average settlement at least four years after the accounting date. -/
def DiscountCase.settlementFarEnough (d : DiscountCase) : Bool :=
  decide (d.accountingDate.addMonths 48 ≤ d.expectedSettlement)

/-- Art. 60(1)(g)(v): the rate does not exceed any of the three caps. -/
def DiscountCase.rateWithinCaps (d : DiscountCase) : Bool :=
  decide (d.rateBp ≤ d.prudentEstimateBp) && decide (d.rateBp ≤ d.fiveYearIncomeBp) &&
    decide (d.rateBp ≤ d.lastYearIncomeBp)

/-- Art. 60(1)(g) first subparagraph: implicit discounting or deduction is prohibited. -/
def implicitDiscountingAllowed : Bool := false

/-- Art. 60(1)(g) second subparagraph: explicit discounting, if the Member State permits it and
points (i) to (v) are met. -/
def explicitDiscountingAllowed (msPermits : Bool) (d : DiscountCase) : Bool :=
  msPermits && d.settlementFarEnough && d.prudentialBasis && d.allCostFactors && d.adequateData &&
    d.rateWithinCaps

/-- Art. 60(1)(g)(i): no discounting without settlement at least four years away. -/
theorem discounting_needs_four_years (ms : Bool) (d : DiscountCase)
    (h : explicitDiscountingAllowed ms d = true) : d.settlementFarEnough = true := by
  simp only [explicitDiscountingAllowed, Bool.and_eq_true] at h
  exact h.1.1.1.1.2

/-- Art. 60(1)(g)(v): an allowed rate never exceeds last year's investment income. -/
theorem discounting_rate_cap (ms : Bool) (d : DiscountCase)
    (h : explicitDiscountingAllowed ms d = true) : d.rateBp ≤ d.lastYearIncomeBp := by
  simp only [explicitDiscountingAllowed, DiscountCase.rateWithinCaps, Bool.and_eq_true,
    decide_eq_true_eq] at h
  exact h.2.2

/-- Art. 60(1)(g)(v): a lower rate stays within the caps. -/
theorem rateWithinCaps_mono (d : DiscountCase) (r : Nat) (hr : r ≤ d.rateBp)
    (h : d.rateWithinCaps = true) : ({ d with rateBp := r }).rateWithinCaps = true := by
  simp only [DiscountCase.rateWithinCaps, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 61(1), Method 1: the provision is the excess of premiums written over claims and expenses
paid, increased if needed to meet present and future obligations. -/
def method1Provision (premiums paid needed : Nat) : Nat := max (premiums - paid) needed

/-- Art. 61(1), Method 1, and Art. 61(3): the provision is replaced by a usual claims provision no
later than the end of the third year following the underwriting year. -/
def method1ReplacementDeadline (underwritingYearEnd : Date) : Date :=
  underwritingYearEnd.addMonths 36

/-- Art. 61(1), Method 2: the figures relate to a year preceding the financial year by no more
than 12 months. -/
def method2LagAllowed (figuresYearEnd financialYearEnd : Date) : Bool :=
  decide (figuresYearEnd < financialYearEnd) &&
    decide (financialYearEnd ≤ figuresYearEnd.addMonths 12)

/-- Art. 61(1): Method 1 never gives less than the amount needed. -/
theorem method1_sufficient (p c n : Nat) : n ≤ method1Provision p c n := Nat.le_max_right _ _

/-! ## Notes on the accounts (Arts. 63, 64) -/

/-- Art. 63, I: the groups of classes of direct non-life insurance. -/
inductive ClassGroup where
  | accidentAndHealth | motorThirdPartyLiability | motorOther | marineAviationTransport
  | fireAndOtherDamage | thirdPartyLiability | creditAndSuretyship | legalExpenses | assistance
  | miscellaneous
  deriving Repr, DecidableEq

/-- Art. 63, I: the ten groups, in the order of the Directive. -/
def classGroups : List ClassGroup :=
  [.accidentAndHealth, .motorThirdPartyLiability, .motorOther, .marineAviationTransport,
   .fireAndOtherDamage, .thirdPartyLiability, .creditAndSuretyship, .legalExpenses, .assistance,
   .miscellaneous]

/-- Art. 63, I: ten groups of classes. -/
theorem classGroups_length : classGroups.length = 10 := rfl

/-- Art. 63, I and II(1): the split between direct insurance and reinsurance acceptances when
acceptances are 10 % or more of gross premiums written. -/
def reinsuranceSplitRequired (acceptances grossPremiums : Nat) : Bool :=
  decide (grossPremiums * 10 ≤ acceptances * 100)

/-- Art. 63, I: ECU 10 million, in euro cents (one euro for one ECU). -/
def groupThreshold : Nat := EuLaw.Economy.Euro.ecuToEuro 1000000000

/-- Art. 63, I: a group is among the three largest when fewer than three groups are larger. -/
def amongThreeLargest (groups : List (ClassGroup × Nat)) (g : ClassGroup × Nat) : Bool :=
  decide ((groups.filter (fun h => decide (g.2 < h.2))).length < 3)

/-- Art. 63, I: whether a group's figures are disclosed: above ECU 10 million of gross direct
premiums, or among the three largest groups. -/
def groupDisclosed (groups : List (ClassGroup × Nat)) (g : ClassGroup × Nat) : Bool :=
  decide (groupThreshold < g.2) || amongThreeLargest groups g

/-- Art. 63, I: the largest group is always disclosed. -/
theorem largest_disclosed (gs : List (ClassGroup × Nat)) (g : ClassGroup × Nat)
    (h : ∀ x ∈ gs, x.2 ≤ g.2) : groupDisclosed gs g = true := by
  have hf : gs.filter (fun x => decide (g.2 < x.2)) = [] := by
    rw [List.filter_eq_nil_iff]
    intro x hx
    have := h x hx
    simp only [decide_eq_true_eq]
    omega
  simp [groupDisclosed, amongThreeLargest, hf]

/-- Art. 63, I: a group above ECU 10 million is always disclosed. -/
theorem above_threshold_disclosed (gs : List (ClassGroup × Nat)) (g : ClassGroup × Nat)
    (h : groupThreshold < g.2) : groupDisclosed gs g = true := by
  simp [groupDisclosed, h]

/-- Art. 63, II(1): a life figure ((a), (b) or (c)) is required only above 10 % of gross direct
premiums. -/
def lifeFigureRequired (figure directPremiums : Nat) : Bool :=
  decide (directPremiums * 10 < figure * 100)

/-- Art. 63, IV: a geographical figure is required only above 5 % of total gross premiums. -/
def geographicalFigureRequired (figure totalPremiums : Nat) : Bool :=
  decide (totalPremiums * 5 < figure * 100)

/-- Art. 63, III: undertakings using Art. 33(4) split gross premiums between life and non-life. -/
def lifeNonLifeSplitRequired (usesArt33_4 : Bool) : Bool := usesArt33_4

/-- Art. 64: commissions for direct insurance business, of any kind, in cents. -/
structure Commissions where
  /-- Acquisition commissions. -/
  acquisition : Nat := 0
  /-- Renewal commissions. -/
  renewal : Nat := 0
  /-- Collection commissions. -/
  collection : Nat := 0
  /-- Portfolio management commissions. -/
  portfolioManagement : Nat := 0
  /-- Any other commissions. -/
  other : Nat := 0
  deriving Repr, DecidableEq

/-- Art. 64: the total amount disclosed in the notes. -/
def Commissions.total (c : Commissions) : Nat :=
  c.acquisition + c.renewal + c.collection + c.portfolioManagement + c.other

/-! ## Consolidated accounts (Arts. 4(2), 65 to 67) -/

/-- Art. 65: the parent undertaking. -/
structure ParentUndertaking where
  /-- An insurance undertaking (Art. 2). -/
  insurance : Bool := false
  /-- Art. 65(2): sole or essential object to acquire holdings and turn them to profit. -/
  holdingObject : Bool := false
  /-- Art. 65(2): the subsidiaries are exclusively or mainly insurance undertakings. -/
  subsidiariesMainlyInsurance : Bool := false
  /-- Art. 4(2): Lloyd's. -/
  lloyds : Bool := false
  deriving Repr, DecidableEq

/-- Arts. 4(2) and 65: what the Directive requires at group level. -/
inductive GroupAccounts where
  /-- Art. 65(1): consolidated accounts and report under Directive 83/349/EEC as adapted. -/
  | consolidated
  /-- Art. 4(2): Lloyd's aggregate accounts. -/
  | aggregate
  /-- Not required by Art. 65. -/
  | notUnderArt65
  deriving Repr, DecidableEq

/-- Arts. 4(2) and 65: the group accounts; `msUsesArt5` when the Member State has recourse to
Art. 5 of Directive 83/349/EEC. -/
def groupAccounts (msUsesArt5 : Bool) (p : ParentUndertaking) : GroupAccounts :=
  if p.lloyds then .aggregate
  else if p.insurance || (!msUsesArt5 && p.holdingObject && p.subsidiariesMainlyInsurance) then
    .consolidated
  else .notUnderArt65

/-- Art. 66(1): Articles of Directive 83/349/EEC that do not apply (Art. 6 is the size exemption). -/
def excludedArticles83_349 : List Nat := [4, 6, 40]

/-- Art. 66(1): an insurance parent consolidates whatever the size of its group. -/
theorem insurance_parent_consolidates (m : Bool) (p : ParentUndertaking) (h1 : p.lloyds = false)
    (h2 : p.insurance = true) : groupAccounts m p = .consolidated := by
  simp [groupAccounts, h1, h2]

/-- Art. 66(2): particulars of Art. 9(2) of Directive 83/349/EEC. -/
inductive SizeParticular where
  | fixedAssets | netTurnover | grossPremiumsWritten
  deriving Repr, DecidableEq

/-- Art. 66(2): gross premiums written (Art. 35) replace fixed assets and net turnover. -/
def sizeParticulars (insurance : Bool) : List SizeParticular :=
  if insurance then [.grossPremiumsWritten] else [.fixedAssets, .netTurnover]

/-- Art. 66(3): horizontal groups under unified management other than by contract or statutes,
including through important and durable reinsurance links. -/
def horizontalGroup (msOption connected unifiedManagement durableReinsuranceLinks : Bool) : Bool :=
  msOption && !connected && (unifiedManagement || durableReinsuranceLinks)

/-- Art. 66(4): derogation from Art. 26(1)(c) of Directive 83/349/EEC (elimination of
intra-group profits). -/
def eliminationDerogation (msPermits normalMarketConditions policyholderRights : Bool) : Bool :=
  msPermits && normalMarketConditions && policyholderRights

/-- Art. 66(5): an included undertaking's balance-sheet date precedes the consolidated one by no
more than six months. -/
def balanceSheetDateUsable (undertakingDate consolidatedDate : Date) : Bool :=
  decide (undertakingDate ≤ consolidatedDate) &&
    decide (consolidatedDate ≤ undertakingDate.addMonths 6)

/-- Art. 66(6): uniform valuation (Art. 29 of Directive 83/349/EEC) is not required for
insurance-specific liabilities or for assets whose value changes affect policyholders' rights. -/
def uniformValuationRequired (insuranceSpecificLiability affectsPolicyholderRights : Bool) : Bool :=
  !(insuranceSpecificLiability || affectsPolicyholderRights)

/-! ## Publication (Art. 68) -/

/-- Art. 68: how a document reaches the public. -/
inductive Availability where
  /-- Published under Art. 3 of Directive 68/151/EEC. -/
  | publishedInRegister
  /-- Available at the head office, copies on request. -/
  | availableAtHeadOffice
  deriving Repr, DecidableEq

/-- Art. 68(1) second subparagraph: annual reports, with the Member State option. -/
def annualReportAvailability (msOption : Bool) : Availability :=
  if msOption then .availableAtHeadOffice else .publishedInRegister

/-- Art. 68(1) and (3): annual and consolidated accounts; undertakings not of a company type of
Art. 1(1) of Directive 78/660/EEC and not required by national law to publish make them available
at least at the head office. -/
def accountsAvailability (companyType nationalPublication : Bool) : Availability :=
  if companyType || nationalPublication then .publishedInRegister else .availableAtHeadOffice

/-- Art. 68(1) and (3): the price of a copy does not exceed its administrative cost. -/
def copyPriceLawful (price administrativeCost : Nat) : Bool := decide (price ≤ administrativeCost)

/-! ## Final provisions (Arts. 70, 71) -/

/-- Art. 70(1): Member States comply before 1 January 1994, so by 31 December 1993. -/
def transpositionDeadline : Date := ⟨1993, 12, 31⟩

/-- Art. 70(2): the deferred first application covers financial years beginning in 1995 or later. -/
def coveredUnderDeferral (financialYearStart : Date) : Bool := decide (1995 ≤ financialYearStart.year)

/-- Art. 71: five years after 1 January 1995, the Council reviews the Member State options. -/
def reviewDate : Date := (⟨1995, 1, 1⟩ : Date).addMonths 60

/-! ## Bridge to other modules (assumption, see the module docstring) -/

/-- Assumption bridge: an insurance undertaking under Arts. 2(1) and 4 is an `insurer` in the
sense of `EuLaw.Company.Audit`. -/
def entityKind (u : Undertaking) : EuLaw.Company.Audit.EntityKind :=
  if isInsuranceUndertaking u then .insurer else .other

/-- Assumption bridge (Art. 2): an insurance undertaking is a public-interest entity as modelled in
`EuLaw.Company.Audit`. -/
theorem insurer_isPIE (u : Undertaking) (h : isInsuranceUndertaking u = true) (d : Bool) :
    EuLaw.Company.Audit.isPIE (entityKind u) d = true := by
  simp [entityKind, h, EuLaw.Company.Audit.isPIE]

/-- Assumption bridge (Art. 2): an insurance undertaking gets none of the size derogations of
`EuLaw.Company.Accounting`, whatever its size. -/
theorem insurer_no_derogation (u : Undertaking) (h : isInsuranceUndertaking u = true)
    (s : EuLaw.Company.Accounting.Size) (ih : Bool) (dr : EuLaw.Company.Accounting.Derogation) :
    EuLaw.Company.Accounting.derogationAvailable s
      (EuLaw.Company.Audit.isPIE (entityKind u) false) ih dr = false := by
  rw [insurer_isPIE u h]
  exact EuLaw.Company.Accounting.pie_no_derogation s ih dr

/-- Art. 72 of 31991L0674: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art72Addressees : List String := ["Member States"]

end EuLaw.Company.InsuranceAccounts

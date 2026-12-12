import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Company.CompanyLaw

/-!
# Directive 2007/36/EC on shareholders' rights (as amended by Directive (EU) 2017/828, SRD II)

Directive 2007/36/EC of the European Parliament and of the Council of 11 July 2007 on the
exercise of certain rights of shareholders in listed companies, OJ L 184, 14.7.2007, p. 17,
ELI <http://data.europa.eu/eli/dir/2007/36/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32007L0036>.

## Version used

Consolidated version 02007L0036-20240109, retrieved from CELLAR on 11 December 2026. It includes
Directive 2014/59/EU (BRRD: Art. 1(4), Art. 5(5) and (6)), Directive (EU) 2017/828 (SRD II:
Chapters Ia and Ib, Arts. 9a to 9c, 14a, 14b), Regulation (EU) 2021/23 (CCP resolution: Art. 1(4),
Art. 5(5)) and Directive (EU) 2023/2864 (ESAP: Art. 14c).

Amendment after that version, checked against its text on CELLAR (32025L0001): Directive (EU)
2025/1 (IRRD), Art. 89, replaces Art. 1(4) to add the resolution tools, powers and mechanisms of
Title III of that Directive; Member States apply it from 30 January 2027 (Art. 100(1) of
Directive 2025/1, `CompanyLaw.d2025_1`). It does not amend Art. 5(5). Modelled by date
(`ResolutionFramework.irrd`).

SRD II dates, read on CELLAR: Directive (EU) 2017/828 was published in OJ L 132, 20.5.2017
(entry into force on the twentieth day, Art. 3); transposition by 10 June 2019 (Art. 2(1) first
subparagraph), and for Arts. 3a, 3b and 3c not later than 24 months after the adoption of the
implementing acts of Arts. 3a(8), 3b(6) and 3c(3) (Art. 2(1) second subparagraph). Those acts are
Commission Implementing Regulation (EU) 2018/1212 of 3 September 2018 (OJ L 223, 4.9.2018), which
applies from 3 September 2020.

Case law (operative parts read on CELLAR): C-391/10 Commission v Belgium (3 February 2011),
C-375/10 Commission v Spain (24 March 2011) and C-390/10 Commission v Luxembourg (14 April 2011)
declare that those Member States failed to adopt, within the period prescribed, the measures
necessary to comply with the Directive (Art. 15). They confirm the transposition deadline only;
no rule is derived from them.

Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: scope (registered office in a Member State and shares admitted to a regulated market
  in a Member State, Art. 1(1)); the competent Member State (Art. 1(2)), including the cascade for
  proxy advisors; the optional exemptions of UCITS, AIFs and cooperatives (Art. 1(3)), never from
  Chapter Ib (Art. 1(3a)); disapplication on resolution (Art. 1(4)), extended to insurance
  resolution from 30 January 2027.
* Art. 2(i): who is a director; Art. 2(j): the minimum content of shareholder identity.
* Art. 3a: the identification threshold of at most 0.5 % (Art. 3a(1)); storage of personal data
  for at most 12 months after the company or intermediary became aware that the person ceased to
  be a shareholder (Art. 3a(4)); ESMA notification by 10 June 2019 (Art. 3a(7)).
* Art. 3c(2): any national deadline to request confirmation of votes is at most three months
  from the vote.
* Art. 3f(2), Art. 3k: Commission reports by 10 June 2022 and 10 June 2023.
* Art. 3g(1), Art. 3j(1): comply or explain (Boolean inputs).
* Art. 5(1): convocation not later than on the 21st day before the meeting; 14 days for a
  meeting which is not an annual general meeting, only where the Member State took up the option,
  the company offers electronic voting accessible to all shareholders and the general meeting so
  decided by at least two thirds of the votes attaching to the shares or capital represented, for
  a duration not later than the next annual general meeting; the optional exception for second
  convocations (10 days, no new item, first convocation compliant).
* Art. 5(3): the content of the convocation; Art. 5(4): the website items, available from the
  21st day before the meeting (shortened when the convocation is lawfully later) to the day of the
  meeting.
* Art. 5(5), (6): shorter notice for a capital increase in early intervention (two thirds of the
  votes validly cast, meeting not within ten calendar days of the convocation), with the single
  deadline and single record date rules switched off.
* Art. 6: agenda items with a justification or draft resolution, the optional AGM-only limit
  (only with a right to call a meeting), a minimum stake of at most 5 % of the share capital,
  individual or collective; the single national deadline counted back from the meeting or the
  convocation; the revised agenda before the record date.
* Art. 7: entitlement fixed by the shares held on the record date, transfers after it being
  irrelevant (Art. 7(1)(b), 7(2)); the register exception (Art. 7(2) second subparagraph); the
  record date not more than 30 days before the meeting and at least 8 clear days after the latest
  permissible convocation date, or 6 for second convocations (Art. 7(3)).
* Art. 9a: binding or advisory vote and the basis for paying directors after each outcome
  (Art. 9a(2), (3)); derogation conditions (Art. 9a(4)); a vote at every material change and at
  least every four years (Art. 9a(5)); policy content (Art. 9a(6), Boolean inputs).
* Art. 9b: advisory vote or, for SMEs, discussion (Art. 9b(4)); publication for 10 years and
  removal of directors' personal data after 10 years (Art. 9b(3), (5)); comparison over at least
  five financial years (Art. 9b(1)(b)).
* Art. 9c: materiality by quantitative ratio (Art. 9c(1)); announcement at the latest at
  conclusion (Art. 9c(2)); report authors (Art. 9c(3)); approval and exclusion of the related
  director or shareholder (Art. 9c(4)); ordinary course on market terms (Art. 9c(5)); the five
  optional exclusions (Art. 9c(6)); aggregation over any 12-month period or the financial year
  (Art. 9c(8)).
* Art. 10(2), Art. 13(5): a limit on the number of proxy holders never prevents one per
  securities account, or one per client; Art. 10(3): the permitted restrictions and the four
  conflict situations.
* Art. 14: the voting results and their publication within a national period of at most 15 days.
* Art. 14b: notification of penalties by 10 June 2019; Art. 14c: ESAP from 10 January 2030,
  collection bodies by 9 January 2030.
* Arts. 15 and 16: transposition by 3 August 2009 (3 August 2012 for the Art. 10(3) restriction),
  entry into force on 3 August 2007.

Not modelled: the transmission duties of intermediaries in Arts. 3b and 3d and the "without
delay" duties of Art. 3a(2), (3) beyond Boolean inputs; the content of Chapter Ib disclosures
(Arts. 3h to 3j); Arts. 11 and 12 (electronic proxy and correspondence voting); the committee
procedure (Art. 14a); Art. 17.

## Assumptions

* Days are counted on the day numbers of `Date.toDays`. "Not later than on the 21st day before
  the day of the meeting" means `convocation + 21 ≤ meeting`.
* Art. 5(1) third subparagraph: "at least 10 days elapse between the final convocation and the
  date of the general meeting" is read like the first subparagraph (`convocation + 10 ≤ meeting`),
  since, unlike Art. 7(3), the text does not exclude both dates.
* Art. 5(5): "does not take place within ten calendar days of the convocation" is a period of ten
  days counted under Reg 1182/71 Art. 3(1) from the day after the convocation; the meeting must
  fall after its last day. As the period is in calendar days, the Art. 3(4) extension is not
  applied.
* Art. 7(3): the latest permissible convocation date is the meeting day minus the shortest notice
  period national law allows (at least the Art. 5(1) minimum); "at least eight days elapse" with
  both dates excluded means `latest + 8 < record`.
* Art. 3a(1), Art. 6(2): percentages are in basis points and compared by cross-multiplication;
  identification is possible above the threshold in either shares or voting rights.
* Art. 9a(5): "at least every four years" is read as a next vote no later than 48 months after
  the previous one (`Date.addMonths`).
* Art. 9c(8): "any 12-month period" covers transactions concluded less than 12 months before the
  current one; the financial year starts on the first day of a given month.
* Art. 14(2): the 15-day ceiling is counted under Reg 1182/71 Art. 3, including the extension to
  the next working day.
-/

namespace EuLaw.Company.ShareholderRights

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 3a(7), 3f, 3k, 14b, 14c, 15, 16) -/

/-- Art. 16: publication in OJ L 184, 14.7.2007. -/
def published : Date := ⟨2007, 7, 14⟩

/-- Art. 16: entry into force on the 20th day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 16: the Directive entered into force on 3 August 2007. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2007, 8, 3⟩ := by decide

/-- Art. 15 first paragraph: transposition by 3 August 2009. -/
def transpositionDeadline : Date := ⟨2009, 8, 3⟩

/-- Art. 15 second paragraph: Member States which on 1 July 2006 restricted proxy holders under
    Art. 10(3) second subparagraph point (ii) had until 3 August 2012. -/
def proxyRestrictionDeadline (restrictedOn1July2006 : Bool) : Date :=
  if restrictedOn1July2006 then ⟨2012, 8, 3⟩ else transpositionDeadline

/-- Art. 15: the late deadline is never earlier than the general one. -/
theorem proxyRestrictionDeadline_ge (b : Bool) :
    transpositionDeadline ≤ proxyRestrictionDeadline b := by
  cases b <;> decide

/-- Directive 2017/828, Art. 3: SRD II, published in OJ L 132, 20.5.2017, in force on the
    twentieth day. -/
def srd2InForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2017, 5, 20⟩ none

/-- Directive 2017/828, Art. 2(1) first subparagraph: transposition by 10 June 2019; the same date
    applies to the ESMA notification of Art. 3a(7) and the penalties notification of Art. 14b. -/
def srd2Transposition : Date := ⟨2019, 6, 10⟩

/-- Arts. 3a(8), 3b(6), 3c(3): adoption of Implementing Regulation (EU) 2018/1212. -/
def implementingActsAdopted : Date := ⟨2018, 9, 3⟩

/-- Directive 2017/828, Art. 2(1) second subparagraph: Arts. 3a, 3b and 3c apply 24 months after
    the adoption of the implementing acts. -/
def chapterIaDeadline : Date := implementingActsAdopted.addMonths 24

/-- Arts. 3a to 3c: the Chapter Ia deadline is 3 September 2020. -/
theorem chapterIaDeadline_eq : chapterIaDeadline = ⟨2020, 9, 3⟩ := by decide

/-- Art. 3k(1): Commission report on Arts. 3g to 3i by 10 June 2022. -/
def reviewInvestorsReport : Date := ⟨2022, 6, 10⟩

/-- Art. 3k(2) and Art. 3f(2): reports on proxy advisors (Art. 3j) and on Chapter Ia by
    10 June 2023. -/
def reviewProxyAndChapterIaReport : Date := ⟨2023, 6, 10⟩

/-- Art. 14c(1): ESAP submission applies from 10 January 2030. -/
def esapFrom : Date := ⟨2030, 1, 10⟩

/-- Art. 14c(3): collection bodies designated by 9 January 2030. -/
def collectionBodyDeadline : Date := ⟨2030, 1, 9⟩

/-- Art. 14c(1): information made public under Arts. 3g(1), 3h(1), (2), 3j(1), (2), 9a(7), 9b(5),
    9c(2), (7) and 14(2). -/
inductive EsapItem where
  | engagementPolicy | investmentStrategy | proxyAdvisorCode | remunerationPolicy
  | remunerationReport | relatedPartyTransaction | votingResults
  deriving DecidableEq, Repr

/-- Art. 14c(1): submission to the collection body is required from 10 January 2030. -/
def esapRequired (d : Date) (_ : EsapItem) : Bool := decide (esapFrom ≤ d)

/-! ## Scope (Art. 1) -/

/-- Art. 1(3): types of company a Member State may exempt. -/
inductive ExemptType where
  | ucits | aif | cooperative
  deriving DecidableEq, Repr

/-- Chapters of the Directive, for Art. 1(3a). -/
inductive Chapter where
  | general | chapterIa | chapterIb | chapterII
  deriving DecidableEq, Repr

/-- Art. 1(1): a company within the Directive. -/
structure Company where
  /-- Member State of the registered office, if in the Union. -/
  registeredOffice : Option String
  /-- Shares admitted to trading on a regulated market situated or operating in a Member State. -/
  admittedToRegulatedMarket : Bool
  /-- Exemptable type under Art. 1(3), if any. -/
  exemptType : Option ExemptType := none
  deriving Repr

/-- Art. 1(3), (3a): the exemption applies if the Member State used it, never for Chapter Ib. -/
def exempted (c : Company) (msExempts : Bool) (ch : Chapter) : Bool :=
  c.exemptType.isSome && msExempts && ch != .chapterIb

/-- Art. 1(1), (3), (3a): whether a chapter applies to the company. -/
def applies (c : Company) (msExempts : Bool) (ch : Chapter) : Bool :=
  c.registeredOffice.isSome && c.admittedToRegulatedMarket && !exempted c msExempts ch

/-- Art. 1(3a): the exemption never removes Chapter Ib. -/
theorem chapterIb_not_exempted (c : Company) (b : Bool) : exempted c b .chapterIb = false := by
  simp [exempted]

/-- Art. 1(2) first subparagraph: the competent Member State is that of the registered office. -/
def competentState (c : Company) : Option String := c.registeredOffice

/-- Art. 1(2)(b): for proxy advisors, registered office, else head office, else establishment. -/
def proxyAdvisorState (registered head establishment : Option String) : Option String :=
  match registered, head with
  | some s, _ => some s
  | none, some s => some s
  | none, none => establishment

/-- Art. 1(4): resolution frameworks whose tools disapply the Directive. -/
inductive ResolutionFramework where
  /-- Title IV of Directive 2014/59/EU. -/
  | brrd
  /-- Title V of Regulation (EU) 2021/23. -/
  | ccprr
  /-- Title III of Directive (EU) 2025/1, added by its Art. 89. -/
  | irrd
  deriving DecidableEq, Repr

/-- Art. 1(4) as replaced by Art. 89 of Directive 2025/1, applicable from 30 January 2027. -/
def resolutionDisapplies (d : Date) : ResolutionFramework → Bool
  | .brrd | .ccprr => true
  | .irrd => decide (EuLaw.Company.CompanyLaw.d2025_1 ≤ d)

/-! ## Definitions (Art. 2) -/

/-- Art. 2(i): positions relevant for the notion of director. -/
inductive Position where
  | bodyMember | ceo | deputyCeo | similarFunction
  deriving DecidableEq, Repr

/-- Art. 2(i): (i) members of the bodies, (ii) the CEO and deputy CEO, (iii) similar functions
    only where the Member State so determines. -/
def isDirector (msIncludesSimilar : Bool) : Position → Bool
  | .bodyMember | .ceo | .deputyCeo => true
  | .similarFunction => msIncludesSimilar

/-- Art. 2(j): the information regarding shareholder identity transmitted. -/
structure IdentityInfo where
  /-- Art. 2(j)(i): name and contact details. -/
  nameAndContact : Bool
  /-- Art. 2(j)(i): registration number or unique identifier, for legal persons. -/
  registrationOrLei : Bool
  /-- Art. 2(j)(ii): number of shares held. -/
  sharesHeld : Bool
  deriving Repr

/-- Art. 2(j): the minimum content of information regarding shareholder identity. -/
def IdentityInfo.complete (i : IdentityInfo) (legalPerson : Bool) : Bool :=
  i.nameAndContact && i.sharesHeld && (!legalPerson || i.registrationOrLei)

/-! ## Identification of shareholders (Art. 3a) -/

/-- Art. 3a(1): the maximum national identification threshold, 0.5 % in basis points. -/
def maxIdentificationThresholdBp : Nat := 50

/-- Art. 3a(1): a national threshold (none: every shareholder) is valid if at most 0.5 %. -/
def identificationThresholdValid : Option Nat → Bool
  | none => true
  | some t => decide (t ≤ maxIdentificationThresholdBp)

/-- Art. 3a(1): a holding of `held` out of `total` is above a threshold in basis points. -/
def above (t held total : Nat) : Bool := decide (t * total < held * 10000)

/-- Art. 3a(1): the company may request identification of a shareholder holding more than the
    national percentage of shares or of voting rights. -/
def identifiable (threshold : Option Nat) (shares totalShares votes totalVotes : Nat) : Bool :=
  match threshold with
  | none => true
  | some t => above t shares totalShares || above t votes totalVotes

/-- Helper for Art. 3a(1): being above a threshold is monotone in the holding. -/
theorem above_mono {t a b total : Nat} (h : a ≤ b) (ha : above t a total = true) :
    above t b total = true := by
  have : a * 10000 ≤ b * 10000 := Nat.mul_le_mul_right 10000 h
  simp only [above, decide_eq_true_eq] at *
  exact Nat.lt_of_lt_of_le ha this

/-- Helper for Art. 3a(1): a lower threshold catches whatever a higher one catches. -/
theorem above_of_le_threshold {s t held total : Nat} (h : s ≤ t) (ht : above t held total = true) :
    above s held total = true := by
  have : s * total ≤ t * total := Nat.mul_le_mul_right total h
  simp only [above, decide_eq_true_eq] at *
  exact Nat.lt_of_le_of_lt this ht

/-- Art. 3a(1): under any valid threshold, a holder of more than 0.5 % of the shares can always
    be identified. -/
theorem identifiable_above_half_percent {th : Option Nat} (hv : identificationThresholdValid th = true)
    {shares totalShares : Nat} (votes totalVotes : Nat) (h : above 50 shares totalShares = true) :
    identifiable th shares totalShares votes totalVotes = true := by
  cases th with
  | none => rfl
  | some t =>
    have ht : t ≤ 50 := of_decide_eq_true hv
    simp [identifiable, above_of_le_threshold ht h]

/-- Art. 3a(4): personal data may not be stored for the purpose of Art. 3a longer than 12 months
    after awareness that the person ceased to be a shareholder. -/
def storageLimit (awareOfCessation : Date) : Date := awareOfCessation.addMonths 12

/-- Art. 3a(4): storage until `until` is lawful (sector-specific longer periods aside). -/
def storageLawful (awareOfCessation untilD : Date) (sectorLongerPeriod : Bool) : Bool :=
  sectorLongerPeriod || decide (untilD ≤ storageLimit awareOfCessation)

/-- Art. 3a(2), (3): the identity information reaches the company when every intermediary of the
    chain passes on the request and the holder of the information responds (Boolean inputs). -/
def chainResponds (relays : List Bool) (holderResponds : Bool) : Bool :=
  relays.all id && holderResponds

/-! ## Confirmation of votes (Art. 3c(2)) -/

/-- Art. 3c(2) second subparagraph: a national deadline to request confirmation is valid if it
    is not longer than three months from the date of the vote. -/
def confirmationDeadlineValid (vote deadline : Date) : Bool :=
  decide (deadline ≤ vote.addMonths 3)

/-! ## Chapter Ib, comply or explain (Arts. 3g, 3j) -/

/-- Art. 3g(1): institutional investors and asset managers comply with (a) and (b) or publicly
    explain why not. -/
def engagementCompliant (policyDisclosed implementationDisclosed explained : Bool) : Bool :=
  (policyDisclosed && implementationDisclosed) || explained

/-- Art. 3j(1): proxy advisors refer to a code of conduct and report on it, or explain. -/
def proxyAdvisorCompliant (appliesCode reports explained : Bool) : Bool :=
  (appliesCode && reports) || (!appliesCode && explained)

/-! ## Notice of the general meeting (Art. 5) -/

/-- Art. 5(1): annual general meeting or other general meeting. -/
inductive MeetingKind where
  | annual | other
  deriving DecidableEq, Repr

/-- Art. 5(1) second subparagraph: the conditions for the 14-day period. -/
structure ShortNotice where
  /-- The Member State took up the option. -/
  msOption : Bool
  /-- The company offers electronic voting accessible to all shareholders. -/
  electronicVoting : Bool
  /-- Votes in favour of the general meeting decision. -/
  votesFor : Nat
  /-- Votes attaching to the shares or the subscribed capital represented. -/
  represented : Nat
  /-- The meeting is held before the next annual general meeting after the decision. -/
  beforeNextAGM : Bool
  deriving Repr

/-- Art. 5(1) second subparagraph: no shortening at all. -/
def ShortNotice.none : ShortNotice := ⟨false, false, 0, 0, false⟩

/-- Art. 5(1) second subparagraph: a majority of not less than two thirds. -/
def ShortNotice.twoThirds (s : ShortNotice) : Bool := decide (2 * s.represented ≤ 3 * s.votesFor)

/-- Art. 5(1) second subparagraph: the 14-day period is available. -/
def shortNoticeAvailable (k : MeetingKind) (s : ShortNotice) : Bool :=
  k == .other && s.msOption && s.electronicVoting && s.twoThirds && s.beforeNextAGM

/-- Art. 5(1): minimum notice in days, 21 or 14. -/
def minNoticeDays (k : MeetingKind) (s : ShortNotice) : Nat :=
  if shortNoticeAvailable k s then 14 else 21

/-- Art. 5(1): the convocation is issued not later than on the minimum-th day before the meeting. -/
def convocationTimely (k : MeetingKind) (s : ShortNotice) (convocation meeting : Date) : Bool :=
  decide (convocation.toDays + minNoticeDays k s ≤ meeting.toDays)

/-- Art. 5(1): the 14-day period requires all five conditions. -/
theorem shortNotice_conditions {k : MeetingKind} {s : ShortNotice} (h : minNoticeDays k s = 14) :
    k = .other ∧ s.msOption = true ∧ s.electronicVoting = true ∧ s.twoThirds = true ∧
      s.beforeNextAGM = true := by
  unfold minNoticeDays at h
  split at h
  · rename_i hs
    simp only [shortNoticeAvailable, Bool.and_eq_true, beq_iff_eq] at hs
    exact ⟨hs.1.1.1.1, hs.1.1.1.2, hs.1.1.2, hs.1.2, hs.2⟩
  · omega

/-- Art. 5(1): an annual general meeting always needs 21 days. -/
theorem annual_twentyOne (s : ShortNotice) : minNoticeDays .annual s = 21 := by
  simp [minNoticeDays, shortNoticeAvailable]

/-- Art. 5(1): the minimum notice lies between 14 and 21 days. -/
theorem minNotice_bounds (k : MeetingKind) (s : ShortNotice) :
    14 ≤ minNoticeDays k s ∧ minNoticeDays k s ≤ 21 := by
  unfold minNoticeDays; split <;> omega

/-- Art. 5(1): a convocation 21 days ahead is timely for every meeting. -/
theorem timely_of_21 (k : MeetingKind) (s : ShortNotice) {c m : Date}
    (h : c.toDays + 21 ≤ m.toDays) : convocationTimely k s c m = true := by
  have := (minNotice_bounds k s).2
  simp only [convocationTimely, decide_eq_true_eq]
  omega

/-- Art. 5(1): an earlier convocation is still timely. -/
theorem timely_of_earlier (k : MeetingKind) (s : ShortNotice) {a b m : Date} (hab : a ≤ b)
    (h : convocationTimely k s b m = true) : convocationTimely k s a m = true := by
  have : a.toDays ≤ b.toDays := hab
  simp only [convocationTimely, decide_eq_true_eq] at *
  omega

/-- Art. 5(1) third subparagraph: second or subsequent convocation for lack of quorum. -/
structure SecondConvocation where
  /-- The Member State uses the option. -/
  msOption : Bool
  /-- Art. 5 was complied with for the first convocation. -/
  firstCompliant : Bool
  /-- A new item is put on the agenda. -/
  newItem : Bool
  deriving Repr

/-- Art. 5(1) third subparagraph: the 10-day period applies. -/
def SecondConvocation.shortened (sc : SecondConvocation) : Bool :=
  sc.msOption && sc.firstCompliant && !sc.newItem

/-- Art. 5(1): minimum notice in days for a second convocation. -/
def secondNoticeDays (sc : SecondConvocation) (k : MeetingKind) (s : ShortNotice) : Nat :=
  if sc.shortened then 10 else minNoticeDays k s

/-- Art. 5(1) third subparagraph: a new agenda item removes the shortening. -/
theorem newItem_full_notice (sc : SecondConvocation) (k : MeetingKind) (s : ShortNotice)
    (h : sc.newItem = true) : secondNoticeDays sc k s = minNoticeDays k s := by
  simp [secondNoticeDays, SecondConvocation.shortened, h]

/-- Art. 5(3): the content of the convocation. -/
structure Convocation where
  /-- Art. 5(3)(a): time, place and proposed agenda. -/
  whenWhereAgenda : Bool
  /-- Art. 5(3)(b)(i): rights under Arts. 6 and 9 and their deadlines (or deadlines plus a
      reference to the website). -/
  rightsAndDeadlines : Bool
  /-- Art. 5(3)(b)(ii): proxy voting procedure and forms. -/
  proxyProcedure : Bool
  /-- Art. 5(3)(b)(iii): correspondence or electronic voting, where applicable. -/
  remoteVoting : Bool
  /-- Art. 5(3)(c): the record date and its effect, where applicable. -/
  recordDateStated : Bool
  /-- Art. 5(3)(d): where the full documents and draft resolutions are obtained. -/
  whereDocuments : Bool
  /-- Art. 5(3)(e): the address of the website. -/
  websiteAddress : Bool
  deriving Repr

/-- Art. 5(3): the convocation is complete; points (b)(iii) and (c) only where applicable. -/
def Convocation.complete (c : Convocation) (remoteVotingOffered recordDateApplies : Bool) : Bool :=
  c.whenWhereAgenda && c.rightsAndDeadlines && c.proxyProcedure &&
    (!remoteVotingOffered || c.remoteVoting) && (!recordDateApplies || c.recordDateStated) &&
    c.whereDocuments && c.websiteAddress

/-- Art. 5(4): the first day from which the information must be on the website at the latest:
    the 21st day before the meeting, or the convocation day when it is lawfully issued later. -/
def websiteFromDay (convocation meeting : Date) : Nat :=
  max (meeting.toDays - 21) convocation.toDays

/-- Art. 5(4): continuous availability from `fromD` to `untilD`, including the meeting day. -/
def websiteCompliant (convocation meeting fromD untilD : Date) : Bool :=
  decide (fromD.toDays ≤ websiteFromDay convocation meeting) && decide (meeting ≤ untilD)

/-- Art. 5(4) last subparagraph: with a convocation 21 days ahead the period is not shortened. -/
theorem websiteFrom_of_21 {c m : Date} (h : c.toDays + 21 ≤ m.toDays) :
    websiteFromDay c m = m.toDays - 21 := by
  simp only [websiteFromDay]; omega

/-- Art. 5(4): the website items. -/
structure WebsiteItems where
  /-- Art. 5(4)(a). -/
  convocation : Bool
  /-- Art. 5(4)(b): total shares and voting rights, per class. -/
  totals : Bool
  /-- Art. 5(4)(c). -/
  documents : Bool
  /-- Art. 5(4)(d): draft resolution or comment for each item. -/
  draftsOrComments : Bool
  /-- Art. 5(4)(e): proxy and correspondence forms, unless sent to each shareholder. -/
  forms : Bool
  deriving Repr

/-- Art. 5(4): the website items are complete. -/
def WebsiteItems.complete (w : WebsiteItems) (formsSentDirectly : Bool) : Bool :=
  w.convocation && w.totals && w.documents && w.draftsOrComments && (formsSentDirectly || w.forms)

/-- Art. 5(5): early intervention capital increase under BRRD Arts. 27 or 29 or CCPRR Art. 18. -/
structure EarlyIntervention where
  /-- Votes in favour. -/
  votesFor : Nat
  /-- Votes validly cast. -/
  votesCast : Nat
  /-- The conditions of Art. 27 or 29 of Directive 2014/59/EU or Art. 18 of Reg 2021/23 are met. -/
  conditionsMet : Bool
  /-- The capital increase is necessary to avoid the conditions for resolution. -/
  necessary : Bool
  deriving Repr

/-- Art. 5(5): the shorter notice is lawful: two thirds of votes validly cast, conditions met,
    and the meeting does not take place within ten calendar days of the convocation. -/
def earlyInterventionNoticeOk (e : EarlyIntervention) (convocation meeting : Date) : Bool :=
  decide (2 * e.votesCast ≤ 3 * e.votesFor) && e.conditionsMet && e.necessary &&
    decide (Period.lastDay convocation (.days 10) < meeting.toDays)

/-- Art. 5(5): the meeting is held at least 11 days after the convocation. -/
theorem earlyIntervention_eleven {e : EarlyIntervention} {c m : Date}
    (h : earlyInterventionNoticeOk e c m = true) : c.toDays + 11 ≤ m.toDays := by
  have hl : Period.lastDay c (.days 10) = c.toDays + 10 := rfl
  simp only [earlyInterventionNoticeOk, Bool.and_eq_true, decide_eq_true_eq, hl] at h
  omega

/-- Art. 5(6): the single deadline of Art. 6(3) and single record date of Art. 7(3) are not
    required for an Art. 5(5) meeting. -/
def singleDatesRequired (earlyInterventionMeeting : Bool) : Bool := !earlyInterventionMeeting

/-! ## Agenda items and draft resolutions (Art. 6) -/

/-- Art. 6(2): the maximum minimum stake, 5 % of the share capital in basis points. -/
def maxStakeBp : Nat := 500

/-- Art. 6(2): a national minimum stake is valid if at most 5 %. -/
def stakeValid (bp : Nat) : Bool := decide (bp ≤ maxStakeBp)

/-- Helper for Art. 6(1): total of collective holdings. -/
def total : List Nat → Nat
  | [] => 0
  | h :: hs => h + total hs

/-- Art. 6(1), (2): shareholders acting individually or collectively meet the stake. -/
def meetsStake (bp : Nat) (holdings : List Nat) (capital : Nat) : Bool :=
  decide (bp * capital ≤ total holdings * 10000)

/-- Art. 6(1)(a): an item is accompanied by a justification or a draft resolution. -/
def itemAdmissible (justification draftResolution : Bool) : Bool := justification || draftResolution

/-- Art. 6(1) second subparagraph: limiting the right to the AGM requires a right to call, or to
    require the company to call, another general meeting. -/
def agmOnlyLimitValid (agmOnly rightToCall : Bool) : Bool := !agmOnly || rightToCall

/-- Art. 6(2): under any valid stake, holders of 5 % of the share capital qualify. -/
theorem meetsStake_five_percent {bp : Nat} (hv : stakeValid bp = true) {hs : List Nat}
    {capital : Nat} (h : 500 * capital ≤ total hs * 10000) : meetsStake bp hs capital = true := by
  have hb : bp ≤ 500 := of_decide_eq_true hv
  have : bp * capital ≤ 500 * capital := Nat.mul_le_mul_right capital hb
  simp only [meetsStake, decide_eq_true_eq]
  exact Nat.le_trans this h

/-- Art. 6(1): a further shareholder joining a qualifying group keeps it qualifying. -/
theorem meetsStake_join {bp capital : Nat} (x : Nat) {hs : List Nat}
    (h : meetsStake bp hs capital = true) : meetsStake bp (x :: hs) capital = true := by
  have : total hs * 10000 ≤ total (x :: hs) * 10000 := by
    apply Nat.mul_le_mul_right; simp only [total]; omega
  simp only [meetsStake, decide_eq_true_eq] at *
  exact Nat.le_trans h this

/-- Art. 6(3): reference point of the national deadline. -/
inductive DeadlineRef where
  | meeting | convocation
  deriving DecidableEq, Repr

/-- Art. 6(3): a single national deadline, a number of days before the meeting or convocation. -/
structure AgendaDeadline where
  /-- Reference date. -/
  ref : DeadlineRef
  /-- Number of days before it. -/
  days : Nat
  deriving Repr

/-- Art. 6(3): the last day for exercising the right of Art. 6(1)(a). -/
def AgendaDeadline.lastDay (d : AgendaDeadline) (convocation meeting : Date) : Nat :=
  match d.ref with
  | .meeting => meeting.toDays - d.days
  | .convocation => convocation.toDays - d.days

/-- Art. 6(3): the request is in time. -/
def requestTimely (d : AgendaDeadline) (convocation meeting request : Date) : Bool :=
  decide (request.toDays ≤ d.lastDay convocation meeting)

/-- Art. 6(3): an earlier request is still in time. -/
theorem requestTimely_of_earlier (d : AgendaDeadline) {c m a b : Date} (hab : a ≤ b)
    (h : requestTimely d c m b = true) : requestTimely d c m a = true := by
  have : a.toDays ≤ b.toDays := hab
  simp only [requestTimely, decide_eq_true_eq] at *
  omega

/-- Art. 6(4): a revised agenda is made available before the record date or, without one,
    sufficiently in advance (Boolean input). -/
def revisedAgendaTimely (available : Date) (record : Option Date) (sufficientlyEarly : Bool) :
    Bool :=
  match record with
  | some r => decide (available < r)
  | none => sufficientlyEarly

/-! ## Record date (Art. 7) -/

/-- Art. 7(2) second subparagraph: a record date is required unless the Member State uses the
    register exception and the company identifies its shareholders on the day of the meeting. -/
def recordDateRequired (msRegisterException registerOnMeetingDay : Bool) : Bool :=
  !(msRegisterException && registerOnMeetingDay)

/-- Art. 7(3): a record date `record` is lawful for `meeting` when the latest permissible
    convocation day is `latest`: not more than 30 days before the meeting, before the meeting,
    and with at least `clear` days between, both dates excluded. -/
def recordDateOk (clear latest record meeting : Nat) : Bool :=
  decide (meeting ≤ record + 30) && decide (record < meeting) && decide (latest + clear < record)

/-- Art. 7(3): a national rule fixing the record date `k` days before the meeting, with minimum
    notice `notice` days and `clear` days required. -/
def recordRuleValid (clear notice k : Nat) : Bool :=
  decide (1 ≤ k) && decide (k ≤ 30) && decide (k + clear + 1 ≤ notice)

/-- Art. 7(3): clear days for a first convocation (8) and, at the Member State's option, for a
    second convocation (6). -/
def clearDays (secondConvocation msSixDays : Bool) : Nat :=
  if secondConvocation && msSixDays then 6 else 8

/-- Art. 7(3): a valid national rule gives a lawful record date for every meeting. -/
theorem recordRule_sound {clear notice k : Nat} (h : recordRuleValid clear notice k = true)
    (meeting : Nat) (hm : notice ≤ meeting) :
    recordDateOk clear (meeting - notice) (meeting - k) meeting = true := by
  simp only [recordRuleValid, recordDateOk, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Art. 7(3) with Art. 5(1): under the 21-day minimum the record date lies between 30 and 12
    days before the meeting. -/
theorem recordRule_21 (k : Nat) : recordRuleValid 8 21 k = true ↔ 1 ≤ k ∧ k ≤ 12 := by
  simp only [recordRuleValid, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Art. 7(3) with Art. 5(1) second subparagraph: where 14-day notice is possible, the record date
    is at most 5 days before the meeting. -/
theorem recordRule_14 (k : Nat) : recordRuleValid 8 14 k = true ↔ 1 ≤ k ∧ k ≤ 5 := by
  simp only [recordRuleValid, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Art. 7(3): a record date 30 days before is never valid under the 21-day minimum (the 30-day
    ceiling is not the binding constraint). -/
theorem recordRule_30_invalid_21 : recordRuleValid 8 21 30 = false := by decide

/-- Art. 7(3): a longer national notice period admits every record date a shorter one admits. -/
theorem recordRule_mono_notice {clear n₁ n₂ k : Nat} (h : n₁ ≤ n₂)
    (hv : recordRuleValid clear n₁ k = true) : recordRuleValid clear n₂ k = true := by
  simp only [recordRuleValid, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Art. 7(1)(b), 7(2): a purchase or sale of shares on a day. -/
structure Trade where
  /-- Day number of the trade. -/
  day : Nat
  /-- Shares bought. -/
  bought : Nat
  /-- Shares sold. -/
  sold : Nat
  deriving Repr

/-- Art. 7(2): the shares held at the end of `d`. -/
def balanceAt : List Trade → Nat → Int
  | [], _ => 0
  | t :: ts, d => (if t.day ≤ d then (t.bought : Int) - t.sold else 0) + balanceAt ts d

/-- Helper for Art. 7(2): balances add up over concatenated ledgers. -/
theorem balanceAt_append (a b : List Trade) (d : Nat) :
    balanceAt (a ++ b) d = balanceAt a d + balanceAt b d := by
  induction a with
  | nil => simp [balanceAt]
  | cons t ts ih => simp only [List.cons_append, balanceAt, ih]; omega

/-- Helper for Art. 7(2): trades after `d` do not count. -/
theorem balanceAt_later (later : List Trade) (d : Nat) (h : ∀ t ∈ later, d < t.day) :
    balanceAt later d = 0 := by
  induction later with
  | nil => rfl
  | cons t ts ih =>
    have ht : ¬ t.day ≤ d := by have := h t (List.mem_cons_self ..); omega
    have hts : ∀ u ∈ ts, d < u.day := fun u hu => h u (List.mem_cons_of_mem _ hu)
    simp [balanceAt, ht, ih hts]

/-- Art. 7(2): the votes of a shareholder are those of the shares held on the record date. -/
def votesAtMeeting (ledger : List Trade) (record : Date) : Nat := (balanceAt ledger record.toDays).toNat

/-- Art. 7(1)(b), 7(2): transfers between the record date and the meeting do not change the
    votes at the meeting. -/
theorem votes_fixed_at_record (ledger later : List Trade) (record : Date)
    (h : ∀ t ∈ later, record.toDays < t.day) :
    votesAtMeeting (ledger ++ later) record = votesAtMeeting ledger record := by
  simp only [votesAtMeeting, balanceAt_append, balanceAt_later later _ h, Int.add_zero]

/-! ## Remuneration policy (Art. 9a) -/

/-- Art. 9a(2), (3): binding vote or, at the Member State's option, advisory vote. -/
inductive VoteNature where
  | binding | advisory
  deriving DecidableEq, Repr

/-- Art. 9a(2), (3): on what basis directors may be paid after the vote. -/
inductive PayBasis where
  /-- The policy just approved. -/
  | newPolicy
  /-- The existing approved policy (Art. 9a(2) third subparagraph). -/
  | existingPolicy
  /-- Existing practices (Art. 9a(2) second subparagraph). -/
  | existingPractices
  /-- The policy submitted to the advisory vote (Art. 9a(3)). -/
  | submittedPolicy
  deriving DecidableEq, Repr

/-- Art. 9a(2), (3): basis for paying directors after a vote on a proposed policy. -/
def payBasis (n : VoteNature) (approved hasApprovedPolicy : Bool) : PayBasis :=
  match n, approved, hasApprovedPolicy with
  | .binding, true, _ => .newPolicy
  | .binding, false, true => .existingPolicy
  | .binding, false, false => .existingPractices
  | .advisory, _, _ => .submittedPolicy

/-- Art. 9a(2), (3): a rejected policy is followed by a revised one at the following meeting. -/
def mustResubmit (approved : Bool) : Bool := !approved

/-- Art. 9a(2): under a binding vote a rejected policy never becomes the basis of pay. -/
theorem binding_rejected_not_applied (h : Bool) : payBasis .binding false h ≠ .newPolicy := by
  cases h <;> decide

/-- Art. 9a(3): an advisory rejection does not stop pay under the submitted policy (contrast with
    Art. 9a(2)). -/
theorem advisory_rejected_applies (h : Bool) : payBasis .advisory false h = .submittedPolicy := rfl

/-- Art. 9a(5): the latest date of the next vote, four years after the previous one. -/
def nextPolicyVoteDeadline (lastVote : Date) : Date := lastVote.addMonths 48

/-- Art. 9a(5): a vote is due at every material change and in any case after four years. -/
def policyVoteDue (lastVote today : Date) (materialChange : Bool) : Bool :=
  materialChange || decide (nextPolicyVoteDeadline lastVote ≤ today)

/-- Art. 9a(5): a sequence of policy votes respects the four-year cycle. -/
def voteScheduleOk : List Date → Bool
  | a :: b :: rest => decide (b ≤ nextPolicyVoteDeadline a) && voteScheduleOk (b :: rest)
  | _ => true

/-- Art. 9a(5): the deadline is never before the previous vote. -/
theorem lastVote_le_deadline {d : Date} (hd : d.Valid) : d ≤ nextPolicyVoteDeadline d :=
  Date.toDays_le_addMonths hd 48

/-- Art. 9a(5): a later previous vote never gives an earlier deadline. -/
theorem nextPolicyVoteDeadline_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    nextPolicyVoteDeadline a ≤ nextPolicyVoteDeadline b :=
  Date.addMonths_mono ha hb h 48

/-- Art. 9a(4): a temporary derogation from the policy. -/
def derogationAllowed (msAllows procedureInPolicy elementsSpecified exceptional : Bool) : Bool :=
  msAllows && procedureInPolicy && elementsSpecified && exceptional

/-- Art. 9a(6): the content of the remuneration policy (Boolean inputs). -/
structure PolicyContent where
  /-- First subparagraph: contribution to strategy, components and their proportion. -/
  strategyAndComponents : Bool
  /-- Second subparagraph: employees' pay and conditions. -/
  employeeConditions : Bool
  /-- Third subparagraph: criteria for variable remuneration, deferral and reclaim. -/
  variableCriteria : Bool
  /-- Fourth subparagraph: vesting and retention for share-based remuneration. -/
  shareBased : Bool
  /-- Fifth subparagraph: contract duration, notice, pensions, termination. -/
  contracts : Bool
  /-- Sixth subparagraph: decision-making process and conflicts of interest. -/
  process : Bool
  deriving Repr

/-- Art. 9a(6): the policy is complete; the third and fourth subparagraphs apply only where
    variable or share-based remuneration is awarded. -/
def PolicyContent.complete (p : PolicyContent) (hasVariable hasShares : Bool) : Bool :=
  p.strategyAndComponents && p.employeeConditions && (!hasVariable || p.variableCriteria) &&
    (!hasShares || p.shareBased) && p.contracts && p.process

/-! ## Remuneration report (Art. 9b) -/

/-- Art. 9b(4): how the annual general meeting deals with the report. -/
inductive ReportTreatment where
  | advisoryVote | discussion
  deriving DecidableEq, Repr

/-- Art. 9b(4): an advisory vote, or for SMEs, where the Member State allows it, a discussion as a
    separate agenda item. -/
def reportTreatmentOk (t : ReportTreatment) (sme msAllowsDiscussion : Bool) : Bool :=
  match t with
  | .advisoryVote => true
  | .discussion => sme && msAllowsDiscussion

/-- Art. 9b(5): the report stays public for 10 years after the general meeting. -/
def reportPublicUntil (meeting : Date) : Date := meeting.addMonths 120

/-- Art. 9b(3) second subparagraph: directors' personal data are no longer made public after
    10 years from publication of the report. -/
def personalDataPublicUntil (publication : Date) : Date := publication.addMonths 120

/-- Art. 9b(1)(b): the comparison covers at least the five most recent financial years. -/
def comparisonYearsOk (years : Nat) : Bool := decide (5 ≤ years)

/-! ## Related party transactions (Art. 9c) -/

/-- Art. 9c(1): a national quantitative ratio, in basis points of a reference figure (assets,
    revenue, capitalisation, turnover). -/
structure Materiality where
  /-- Ratio in basis points. -/
  ratioBp : Nat
  deriving Repr

/-- Art. 9c(1): a value is material against the reference figure. -/
def Materiality.material (m : Materiality) (reference value : Nat) : Bool :=
  decide (m.ratioBp * reference ≤ value * 10000)

/-- Helper for Art. 9c(1), (8): materiality is monotone in the value. -/
theorem material_mono (m : Materiality) {r a b : Nat} (h : a ≤ b) (ha : m.material r a = true) :
    m.material r b = true := by
  have : a * 10000 ≤ b * 10000 := Nat.mul_le_mul_right 10000 h
  simp only [Materiality.material, decide_eq_true_eq] at *
  exact Nat.le_trans ha this

/-- Art. 9c(1)(a) to (6): a transaction with a related party. -/
structure Rpt where
  /-- Date of conclusion. -/
  date : Date
  /-- The related party. -/
  party : String
  /-- Value in cents. -/
  value : Nat
  /-- Art. 9c(5): ordinary course of business on normal market terms. -/
  ordinaryMarket : Bool := false
  /-- Art. 9c(8): already subject to the obligations of Art. 9c(2) to (4). -/
  subjected : Bool := false
  deriving Repr

/-- Art. 9c(8): aggregation over any 12-month period or the same financial year. -/
inductive Window where
  | twelveMonths
  /-- Financial year starting on the first day of the given month. -/
  | financialYear (startMonth : Nat)
  deriving DecidableEq, Repr

/-- Art. 9c(8): the financial year of a date. -/
def financialYearOf (startMonth : Nat) (d : Date) : Nat :=
  if startMonth ≤ d.month then d.year else d.year - 1

/-- Art. 9c(8): an earlier transaction `t` falls in the window of the current one at `d`. -/
def inWindow (w : Window) (t d : Date) : Bool :=
  match w with
  | .twelveMonths => decide (t ≤ d) && decide (d < t.addMonths 12)
  | .financialYear m => decide (t ≤ d) && financialYearOf m t == financialYearOf m d

/-- Art. 9c(8): the value of earlier transactions with `party` in the window not yet subject to
    the obligations. -/
def aggregate (w : Window) (party : String) (d : Date) : List Rpt → Nat
  | [] => 0
  | t :: ts =>
    (if t.party == party && !t.subjected && inWindow w t.date d then t.value else 0) +
      aggregate w party d ts

/-- Art. 9c(8): more history never lowers the aggregate. -/
theorem aggregate_cons_ge (w : Window) (p : String) (d : Date) (t : Rpt) (ts : List Rpt) :
    aggregate w p d ts ≤ aggregate w p d (t :: ts) := by
  simp only [aggregate]; omega

/-- Art. 9c(6): the optional exclusions. -/
inductive Exclusion where
  /-- (a) transactions with subsidiaries meeting the conditions. -/
  | subsidiary
  /-- (b) types of transaction approved by the general meeting under national law. -/
  | lawRequiresGMApproval
  /-- (c) directors' remuneration under Art. 9a. -/
  | remuneration
  /-- (d) credit institutions' stability measures. -/
  | creditInstitutionStability
  /-- (e) offers to all shareholders on the same terms. -/
  | offeredToAll
  deriving DecidableEq, Repr

/-- Art. 9c: the national choices. -/
structure RptRules where
  /-- Art. 9c(1). -/
  materiality : Materiality
  /-- Art. 9c(8). -/
  window : Window
  /-- Art. 9c(5) second subparagraph: also apply to ordinary market transactions. -/
  includeOrdinary : Bool := false
  /-- Art. 9c(6): exclusions used. -/
  exclusions : List Exclusion := []
  deriving Repr

/-- Art. 9c(2) to (6), (8): announcement and approval are required for transaction `t` given the
    earlier transactions `history`, measured against `reference`. -/
def obligationsApply (r : RptRules) (reference : Nat) (history : List Rpt) (t : Rpt)
    (exclusion : Option Exclusion) : Bool :=
  (!t.ordinaryMarket || r.includeOrdinary) &&
    (match exclusion with
     | some e => !(r.exclusions.contains e)
     | none => true) &&
    r.materiality.material reference (aggregate r.window t.party t.date history + t.value)

/-- Art. 9c(5): an ordinary transaction on market terms is outside Art. 9c(2) to (4) unless the
    Member State brings it in. -/
theorem ordinary_exempt (r : RptRules) (ref : Nat) (hist : List Rpt) (t : Rpt)
    (e : Option Exclusion) (h1 : t.ordinaryMarket = true) (h2 : r.includeOrdinary = false) :
    obligationsApply r ref hist t e = false := by
  simp [obligationsApply, h1, h2]

/-- Art. 9c(8): adding earlier transactions can only trigger the obligations, never remove them. -/
theorem obligations_mono_history (r : RptRules) (ref : Nat) (hist : List Rpt) (u t : Rpt)
    (e : Option Exclusion) (h : obligationsApply r ref hist t e = true) :
    obligationsApply r ref (u :: hist) t e = true := by
  simp only [obligationsApply, Bool.and_eq_true] at *
  refine ⟨h.1, material_mono _ ?_ h.2⟩
  have := aggregate_cons_ge r.window t.party t.date u hist
  omega

/-- Art. 9c(2): the announcement is made at the latest at the conclusion of the transaction. -/
def announcementTimely (announcement conclusion : Date) : Bool := decide (announcement ≤ conclusion)

/-- Art. 9c(3): who may produce the fairness report. -/
inductive ReportAuthor where
  | independentThirdParty | board | auditOrIndependentCommittee
  deriving DecidableEq, Repr

/-- Art. 9c(3): the report is valid if the related parties took no part in its preparation. -/
def fairnessReportOk (_ : ReportAuthor) (relatedPartyInvolved : Bool) : Bool := !relatedPartyInvolved

/-- Art. 9c(4): role of the related party in the approval. -/
inductive RelatedRole where
  | director | shareholder
  deriving DecidableEq, Repr

/-- Art. 9c(4) third and fourth subparagraphs: a related director never takes part; a related
    shareholder may vote only where the Member State allows it with safeguards. -/
def mayTakePart (role : RelatedRole) (msSafeguards : Bool) : Bool :=
  match role with
  | .director => false
  | .shareholder => msSafeguards

/-! ## Proxies (Arts. 10, 13) -/

/-- Art. 10(2), Art. 13(5): the effective limit on proxy holders: a national limit never prevents
    one proxy holder per securities account or, for intermediaries, one per client. -/
def proxyLimit (national : Option Nat) (accounts clients : Nat) : Option Nat :=
  national.map fun n => max n (max accounts clients)

/-- Art. 10(2): a separate proxy holder for each securities account is always possible. -/
theorem proxyLimit_accounts (n accounts clients : Nat) :
    ∀ l, proxyLimit (some n) accounts clients = some l → accounts ≤ l := by
  intro l h
  simp only [proxyLimit, Option.map_some, Option.some.injEq] at h
  omega

/-- Art. 10(3): restrictions a Member State may impose on proxy holders. -/
inductive ProxyRestriction where
  /-- (a) disclosure of facts relevant for a conflict. -/
  | disclosure
  /-- (b) proxies without specific voting instructions. -/
  | noInstructions
  /-- (c) transfer of the proxy. -/
  | transfer
  /-- Any other restriction. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 10(3) first subparagraph: only (a), (b) and (c) are permitted. -/
def restrictionPermitted : ProxyRestriction → Bool
  | .other => false
  | _ => true

/-- Art. 10(3) second subparagraph: situations of conflict of interest. -/
inductive ConflictGround where
  /-- (i) controlling shareholder or entity controlled by it. -/
  | controllingShareholder
  /-- (ii) member of a body of the company or of such shareholder or entity. -/
  | bodyMember
  /-- (iii) employee or auditor. -/
  | employeeOrAuditor
  /-- (iv) family relationship with a person under (i) to (iii). -/
  | family
  deriving DecidableEq, Repr

/-- Art. 13(4): a shareholder acting for clients may split its votes. -/
def splitVotingAllowed (actsForClients : Bool) : Bool := actsForClients

/-! ## Voting results (Art. 14) -/

/-- Art. 14(1): the results established for a resolution. -/
structure VotingResult where
  /-- Shares for which votes were validly cast. -/
  shares : Nat
  /-- Share capital (shares). -/
  capital : Nat
  /-- Votes validly cast. -/
  cast : Nat
  /-- Votes in favour. -/
  favour : Nat
  /-- Votes against. -/
  against : Nat
  /-- Abstentions, where applicable. -/
  abstentions : Nat
  deriving Repr

/-- Art. 14(1): the proportion of the share capital represented, in basis points (rounded down). -/
def VotingResult.proportionBp (v : VotingResult) : Nat :=
  if v.capital = 0 then 0 else v.shares * 10000 / v.capital

/-- Art. 14(1): internal consistency of the established results. -/
def VotingResult.consistent (v : VotingResult) : Bool :=
  decide (v.favour + v.against ≤ v.cast) && decide (v.shares ≤ v.capital)

/-- Art. 14(2): a national publication period is valid if at most 15 days. -/
def publicationPeriodValid (days : Nat) : Bool := decide (days ≤ 15)

/-- Art. 14(2): last day for publishing the results, counted under Reg 1182/71. -/
def resultsDeadline (hol : List Date) (meeting : Date) (days : Nat) : Nat :=
  periodEnd hol meeting (.days (min days 15))

/-- Art. 14(2): the deadline is at least the national number of days (capped at 15) after the
    meeting. -/
theorem resultsDeadline_ge (hol : List Date) (meeting : Date) (days : Nat) :
    meeting.toDays + min days 15 ≤ resultsDeadline hol meeting days :=
  days_le_periodEnd hol meeting (min days 15)

/-- Art. 14(2): the deadline falls on a working day. -/
theorem resultsDeadline_working (hol : List Date) (meeting : Date) (days : Nat) :
    isWorkingDay hol (resultsDeadline hol meeting days) = true :=
  periodEnd_isWorking hol meeting _

/-- Art. 14(2): publication on `pub` is in time. -/
def resultsTimely (hol : List Date) (meeting pub : Date) (days : Nat) : Bool :=
  decide (pub.toDays ≤ resultsDeadline hol meeting days)

/-! ## Equal treatment, questions, electronic participation (Arts. 4, 8, 9) -/

/-- Art. 4: shareholders in the same position are treated equally (votes per share equal). -/
def equalTreatment (votesPerShare : List Nat) : Bool :=
  match votesPerShare with
  | [] => true
  | v :: vs => vs.all (· == v)

/-- Art. 8(1): forms of electronic participation a company may offer. -/
inductive ElectronicForm where
  | transmission | twoWay | remoteVoting
  deriving DecidableEq, Repr

/-- Art. 9(2): an answer is deemed given where the Member State so provides and the information
    is on the website in question and answer format. -/
def answerDeemedGiven (msOption qaOnWebsite : Bool) : Bool := msOption && qaOnWebsite

/-- Art. 14b: penalties notified by 10 June 2019. -/
def penaltiesNotifiedInTime (notified : Date) : Bool := decide (notified ≤ srd2Transposition)

/-! ### Art. 14a of 32007L0036: committee procedure -/

/-- Art. 14a(1) of 32007L0036: the Commission is assisted by the European Securities Committee established by Commission Decision 2001/528/EC ( 17 ), a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art14aCommittee : String := "the European Securities Committee established by Commission Decision 2001/528/EC ( 17 )"

/-- Art. 14a(2) of 32007L0036: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art14aExaminationProcedure : Bool := true

/-- Art. 14a(2) of 32007L0036: no provision that a missing opinion bars adoption. -/
def art14aNoOpinionBars : Bool := false

end EuLaw.Company.ShareholderRights

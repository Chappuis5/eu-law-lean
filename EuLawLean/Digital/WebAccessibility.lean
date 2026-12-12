import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Consumer.Accessibility

/-!
# Directive (EU) 2016/2102 on the accessibility of the websites and mobile applications of public sector bodies

The Web Accessibility Directive. Source: Directive (EU) 2016/2102 of the European Parliament and
of the Council of 26 October 2016, OJ L 327, 2.12.2016, p. 1, ELI
<http://data.europa.eu/eli/dir/2016/2102/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32016L2102>, text retrieved from
CELLAR on 11 December 2026.

## Version used and amendments checked

Version used: the original text `32016L2102`. CELLAR records no amending act and no corrigendum,
so Arts. 1 to 15 are in force as adopted. CELLAR links no judgment of the Court of Justice to the
Directive; none is cited. Pending proposals were not checked against their text; none is
modelled. The implementing acts adopted under Arts. 6(2), 7(2), 8(2) and 8(6) (technical
specifications, model accessibility statement, monitoring methodology, reporting arrangements),
any Commission decision publishing references of harmonised standards under Art. 6(1), and any
delegated act under Art. 6(4) were not read in this run: whether references have been published
or specifications adopted is an input (`StandardsState`), and no version of EN 301 549 other than
V1.1.2 (2015-04), the one named in the Directive, is mentioned.

## Relation to other modules

* `EuLaw.Institutions.OfficialJournal.entryIntoForce` gives the date of entry into force
  (Art. 14).
* `EuLaw.Consumer.Accessibility` (European Accessibility Act, Directive (EU) 2019/882): its
  Art. 2(4) excludes from the EAA five types of website and mobile application content modelled
  on Art. 1(4) of this Directive, with the cut-off date 28 June 2025. `toEAA` maps the shared
  types, and `officeFile_eaa_differs` and `officeFile_needed_differs` show where the two regimes
  part: different cut-off dates, and no active-administrative-process proviso in the EAA.

## Corrections to the brief

* Art. 1(5) on schools, kindergartens and nurseries is a Member State option ("may exclude"),
  not an exclusion made by the Directive itself.
* EN 301 549 V1.1.2 (2015-04) is the fallback of Art. 6(3) where no references to harmonised
  standards are published, not itself the harmonised standard of Art. 6(1); for mobile
  applications the technical specifications of Art. 6(2) come first.
* Art. 1(4) exclusions are conditional: office files unless needed for active administrative
  processes, maps only if essential information is accessible for navigational maps,
  third-party content only if not funded, developed or controlled by the body. Art. 1(4) also
  excludes heritage reproductions (f) and extranets and intranets published before
  23 September 2019 (g).

## Checked figures and rules

* Art. 1(2): websites, independently of the device used for access, and mobile applications of
  public sector bodies must meet the requirements of Art. 4.
* Art. 1(3)(a): websites and mobile applications of public service broadcasters and their
  subsidiaries, and of other bodies or subsidiaries fulfilling a public service broadcasting
  remit, are excluded. Art. 1(3)(b): those of NGOs that do not provide services essential to the
  public or services specifically addressing the needs of, or meant for, persons with
  disabilities are excluded.
* Art. 1(4)(a): office file formats published before 23 September 2018, unless needed for active
  administrative processes; (b): pre-recorded time-based media published before
  23 September 2020; (c): live time-based media; (d): online maps and mapping services, as long
  as essential information is provided in an accessible digital manner for maps intended for
  navigational use; (e): third-party content neither funded nor developed by, nor under the
  control of, the body; (f): reproductions of items in heritage collections that cannot be made
  fully accessible because of (i) incompatibility with preservation or authenticity, or (ii) the
  unavailability of automated and cost-efficient extraction; (g): extranets and intranets
  published before 23 September 2019, until a substantial revision; (h): archives, containing
  only content neither needed for active administrative processes nor updated or edited after
  23 September 2019.
* Art. 1(5): Member States may exclude websites and mobile applications of schools,
  kindergartens or nurseries, except content relating to essential online administrative
  functions.
* Art. 2: minimum harmonisation.
* Art. 3(1): public sector body: the State, regional or local authorities, bodies governed by
  public law (point (4) of Art. 2(1) of Directive 2014/24/EU), or associations of such
  authorities or bodies established for the specific purpose of meeting needs in the general
  interest, not having an industrial or commercial character. Art. 3(2): mobile application
  (not operating systems or hardware). Art. 3(6): time-based media. Art. 3(7): items in heritage
  collections. Art. 3(8): measurement data.
* Art. 4: perceivable, operable, understandable and robust.
* Art. 5(1) to (4): disproportionate burden; assessment by the body itself, taking account of
  (a) size, resources and nature and (b) estimated costs and benefits against benefits for
  persons with disabilities, frequency and duration of use; reliance explained in the
  accessibility statement, with accessible alternatives where appropriate.
* Art. 6(1): presumption from harmonised standards whose references are published in the OJ;
  6(2): for mobile applications, absent such references, the technical specifications adopted by
  implementing act, first due by 23 December 2018; 6(3): absent references, websites by
  EN 301 549 V1.1.2 (2015-04), and mobile applications by the same standard absent the technical
  specifications too; 6(4): delegated update of the EN 301 549 reference.
* Art. 7(1): accessibility statement, detailed, comprehensive, clear, regularly updated,
  accessible format, model statement; on the website, or for mobile applications on the body's
  website or alongside the download information; contents (a) to (c); adequate response within
  a reasonable period. Art. 7(2): model statement by implementing act (advisory procedure) by
  23 December 2018.
* Art. 8(2): monitoring methodology by implementing act (examination procedure) by
  23 December 2018; 8(3): six elements (a) to (f); 8(4): reports by 23 December 2021 and every
  three years thereafter, with measurement data and the use of the enforcement procedure; 8(5):
  four further elements in the first report, and in later reports only where significant changes
  were made; 8(6): reporting arrangements by 23 December 2018; 8(7): monitoring body notified by
  23 September 2018.
* Art. 9(1): enforcement procedure for Arts. 4, 5 and 7(1), handling notifications and requests
  under Art. 7(1)(b) and reviewing the Art. 5 assessment; 9(2): enforcement body notified by
  23 September 2018.
* Art. 10(2): delegation for an indeterminate period from 23 June 2017; 10(6): two months for
  objections, extended by two months.
* Art. 11(2) and (3): advisory and examination procedures of Regulation (EU) No 182/2011.
* Art. 12(1): transposition by 23 September 2018. Art. 12(3): application (a) to websites not
  published before 23 September 2018 from 23 September 2019; (b) to other websites from
  23 September 2020; (c) to mobile applications from 23 June 2021.
* Art. 13: Commission review by 23 June 2022.
* Art. 14: entry into force on the twentieth day after publication (2 December 2016), so on
  22 December 2016.

## Assumptions

* Art. 12(3)(a) and (b) turn on whether "the website" was published before 23 September 2018;
  the input is the date of first publication of the website as a whole, not of individual pages,
  and a later redesign does not move an existing website into point (a).
* Art. 1(4)(h) is read per item of content: the input is the date of the last update or edit of
  the content, and an edit on 23 September 2019 itself is not "after" that date. Following
  recital 32, purely technical maintenance is not an update or edit, so it is not entered.
* Art. 1(4) cut-offs say "before": content published on the cut-off date is not excluded.
* Art. 1(3)(b) is read as applying to any NGO that falls within Art. 3(1); the NGO status and the
  two kinds of services are inputs.
* Art. 5: the Directive itself does not list legitimate reasons. `Reason` follows recital 39:
  an excessive organisational or financial burden, or jeopardy to the body's capacity to fulfil
  its purpose or publish information, are legitimate; lack of priority, time or knowledge, and
  not procuring an accessible content management system, are not. The derogation applies only
  "to the extent" of the burden (Art. 5(1)), so it releases only the parts listed in the
  assessment (`requiredPrinciples`).
* Art. 6: whether content meets a benchmark, and which of the four principles the benchmark (or
  the parts met) covers, are inputs.
* Recital 27: live time-based media kept online or republished should be treated as pre-recorded
  media, in principle within 14 days; this is recital guidance, given only as
  `liveRepublicationGuideline`, and such media should be entered as `prerecordedMedia`.
* Qualitative duties (Art. 4 principles, the elements of the statement, an adequate and
  effective enforcement procedure) are Boolean inputs.

## Doubts

* Art. 10(2) dates the delegation from 23 June 2017, six months after entry into force
  (22 December 2016); the text as retrieved is modelled.
-/

namespace EuLaw.Digital.WebAccessibility

open EuLaw.Time

/-! ## Dates (Arts. 6 to 14) -/

/-- Art. 14: publication in OJ L 327 of 2 December 2016. -/
def publication : Date := ⟨2016, 12, 2⟩

/-- Art. 14: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 14: the Directive entered into force on 22 December 2016. -/
theorem inForce_eq : inForce = ⟨2016, 12, 22⟩ := by decide

/-- Art. 12(1): transposition deadline, 23 September 2018. -/
def transpositionDeadline : Date := ⟨2018, 9, 23⟩

/-- Arts. 8(7) and 9(2): Member States notify the monitoring body and the enforcement body by
    23 September 2018. -/
def bodiesNotificationDeadline : Date := ⟨2018, 9, 23⟩

/-- Arts. 6(2), 7(2), 8(2) and 8(6): the first implementing acts are due by 23 December 2018. -/
def implementingActsDue : Date := ⟨2018, 12, 23⟩

/-- Art. 10(2): the delegation under Art. 6(4) runs for an indeterminate period from
    23 June 2017. -/
def delegationStart : Date := ⟨2017, 6, 23⟩

/-- Art. 13: the Commission review is due by 23 June 2022. -/
def reviewDue : Date := ⟨2022, 6, 23⟩

/-- Art. 8(4): the first report on the outcome of the monitoring is due by 23 December 2021. -/
def firstReportDue : Date := ⟨2021, 12, 23⟩

/-- Art. 8(4): the report of cycle `n` (0 for the first) is due three years after the previous
    one. -/
def reportDue (n : Nat) : Date := firstReportDue.addMonths (36 * n)

/-- Art. 8(4): the report of cycle `n` is due on 23 December of year 2021 + 3n. -/
theorem reportDue_eq (n : Nat) : reportDue n = ⟨2021 + 3 * n, 12, 23⟩ := by
  have h1 : (2021 * 12 + (12 - 1) + 36 * n) / 12 = 2021 + 3 * n := by omega
  have h2 : (2021 * 12 + (12 - 1) + 36 * n) % 12 + 1 = 12 := by omega
  simp only [reportDue, firstReportDue, Date.addMonths, h1, h2]
  simp [daysInMonth]

/-- Art. 8(4): every report is due on or after the first one. -/
theorem firstReport_le_reportDue (n : Nat) : firstReportDue ≤ reportDue n :=
  Date.toDays_le_addMonths (by decide) (36 * n)

/-- Art. 10(6): end of the objection period for a delegated act notified on `notified`, two
    months, or four if extended. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 10(6): a delegated act under Art. 6(4) may enter into force on `d` if no objection was
    expressed and either the period expired or both institutions said they would not object. -/
def delegatedActMayEnterIntoForce (notified : Date) (extended objection bothWaived : Bool)
    (d : Date) : Bool :=
  !objection && (bothWaived || decide (objectionPeriodEnd notified extended < d))

/-- Art. 10(6): an objection always prevents entry into force. -/
theorem objection_blocks (n : Date) (e w : Bool) (d : Date) :
    delegatedActMayEnterIntoForce n e true w d = false := by
  simp [delegatedActMayEnterIntoForce]

/-! ## Art. 12(3): staggered application -/

/-- Arts. 1(2) and 3(2): the two kinds of platform. A website carries the date on which it was
    first published (Art. 12(3)(a) and (b)). -/
inductive Platform where
  /-- A website, independently of the device used for access (Art. 1(2)). -/
  | website (firstPublished : Date)
  /-- A mobile application (Art. 3(2)). -/
  | mobileApp
  deriving DecidableEq, Repr

/-- Art. 12(3)(a): the cut-off for "websites not published before 23 September 2018". -/
def newWebsiteCutoff : Date := ⟨2018, 9, 23⟩

/-- Art. 12(3): the date from which the national measures apply to a platform: (a) websites not
    published before 23 September 2018 from 23 September 2019, (b) other websites from
    23 September 2020, (c) mobile applications from 23 June 2021. -/
def appliesFrom : Platform → Date
  | .website p => if newWebsiteCutoff ≤ p then ⟨2019, 9, 23⟩ else ⟨2020, 9, 23⟩
  | .mobileApp => ⟨2021, 6, 23⟩

/-- Art. 12(3): mobile applications come last; every platform is covered by 23 June 2021. -/
theorem appliesFrom_le_mobile (p : Platform) : appliesFrom p ≤ appliesFrom .mobileApp := by
  cases p with
  | website d =>
    by_cases hc : newWebsiteCutoff ≤ d <;> simp only [appliesFrom, hc, ↓reduceIte] <;> decide
  | mobileApp => exact Nat.le_refl _

/-- Art. 12(3)(a) and (b): new websites come before existing ones. -/
theorem new_before_old (a b : Date) (ha : newWebsiteCutoff ≤ a) (hb : ¬ newWebsiteCutoff ≤ b) :
    appliesFrom (.website a) < appliesFrom (.website b) := by
  simp only [appliesFrom, ha, hb, ↓reduceIte]
  decide

/-- Arts. 12(1) and 12(3): every application date falls after the transposition deadline. -/
theorem transposition_before_application (p : Platform) :
    transpositionDeadline < appliesFrom p := by
  cases p with
  | website d =>
    by_cases hc : newWebsiteCutoff ≤ d <;> simp only [appliesFrom, hc, ↓reduceIte] <;> decide
  | mobileApp => decide

/-! ## Art. 1(3) and Art. 3(1): bodies -/

/-- Art. 3(1): the kinds of body. -/
inductive BodyKind where
  /-- The State. -/
  | state
  /-- A regional authority. -/
  | regionalAuthority
  /-- A local authority. -/
  | localAuthority
  /-- A body governed by public law within point (4) of Art. 2(1) of Directive 2014/24/EU. -/
  | publicLawBody
  /-- An association formed by one or more such authorities or bodies; the flag marks one
      established for the specific purpose of meeting needs in the general interest, not having
      an industrial or commercial character. -/
  | association (generalInterestNotCommercial : Bool)
  /-- Any other body (private undertakings and the like). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(1): the body is a public sector body. -/
def BodyKind.isPublicSectorBody : BodyKind → Bool
  | .state | .regionalAuthority | .localAuthority | .publicLawBody => true
  | .association g => g
  | .other => false

/-- Arts. 1(3), 1(5) and 3(1): the facts about the body that runs the website or application. -/
structure Body where
  /-- Art. 3(1): the kind of body. -/
  kind : BodyKind
  /-- Art. 1(3)(a): a public service broadcaster or its subsidiary, or another body or subsidiary
      fulfilling a public service broadcasting remit. -/
  publicServiceBroadcasting : Bool := false
  /-- Art. 1(3)(b): a non-governmental organisation. -/
  ngo : Bool := false
  /-- Art. 1(3)(b): it provides services that are essential to the public. -/
  essentialServices : Bool := false
  /-- Art. 1(3)(b): it provides services that specifically address the needs of, or are meant
      for, persons with disabilities. -/
  disabilityServices : Bool := false
  /-- Art. 1(5): a school, kindergarten or nursery. -/
  schoolKindergartenNursery : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(3): the websites and mobile applications of the body are excluded. -/
def bodyExcluded (b : Body) : Bool :=
  b.publicServiceBroadcasting || (b.ngo && !b.essentialServices && !b.disabilityServices)

/-- Arts. 1(2), 1(3) and 3(1): the body is a public sector body not excluded by Art. 1(3). -/
def bodyInScope (b : Body) : Bool := b.kind.isPublicSectorBody && !bodyExcluded b

/-! ## Art. 1(4): content -/

/-- Art. 1(4)(a): cut-off for office file formats. -/
def officeFileCutoff : Date := ⟨2018, 9, 23⟩

/-- Art. 1(4)(b): cut-off for pre-recorded time-based media. -/
def prerecordedCutoff : Date := ⟨2020, 9, 23⟩

/-- Art. 1(4)(g): cut-off for extranets and intranets. -/
def intranetCutoff : Date := ⟨2019, 9, 23⟩

/-- Art. 1(4)(h): cut-off for updates or edits of archives. -/
def archiveCutoff : Date := ⟨2019, 9, 23⟩

/-- Art. 1(4): the types of content of a website or mobile application. -/
inductive Content where
  /-- Art. 1(4)(a): office file formats, with publication date and whether needed for active
      administrative processes relating to the tasks of the body. -/
  | officeFile (published : Date) (neededForActiveAdministrativeProcess : Bool)
  /-- Art. 1(4)(b) and Art. 3(6): pre-recorded time-based media, with publication date. -/
  | prerecordedMedia (published : Date)
  /-- Art. 1(4)(c) and Art. 3(6): live time-based media. -/
  | liveMedia
  /-- Art. 1(4)(d): online maps and mapping services; whether intended for navigational use, and
      whether essential information is provided in an accessible digital manner. -/
  | onlineMap (navigational essentialInfoAccessible : Bool)
  /-- Art. 1(4)(e): third-party content; the flag marks content funded or developed by, or under
      the control of, the body. -/
  | thirdParty (fundedDevelopedOrControlled : Bool)
  /-- Art. 1(4)(f) and Art. 3(7): reproductions of items in heritage collections; the flags mark
      the two grounds (i) and (ii) for which they cannot be made fully accessible. -/
  | heritageReproduction (preservationOrAuthenticity noCostEfficientExtraction : Bool)
  /-- Art. 1(4)(g): extranet or intranet content, with publication date and whether the website
      has undergone a substantial revision. -/
  | extranetIntranet (published : Date) (substantiallyRevised : Bool)
  /-- Art. 1(4)(h): archive content; whether needed for active administrative processes, and
      the date of its last update or edit. -/
  | archive (neededForActiveAdministrativeProcess : Bool) (lastUpdated : Date)
  /-- Any other content. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(4): the content is excluded from the Directive. -/
def Content.excluded : Content → Bool
  | .officeFile p needed => decide (p < officeFileCutoff) && !needed
  | .prerecordedMedia p => decide (p < prerecordedCutoff)
  | .liveMedia => true
  | .onlineMap nav ess => !nav || ess
  | .thirdParty ctl => !ctl
  | .heritageReproduction i ii => i || ii
  | .extranetIntranet p revised => decide (p < intranetCutoff) && !revised
  | .archive needed last => !needed && decide (last ≤ archiveCutoff)
  | .other => false

/-- Recital 27 (guidance, not an operative rule): live media kept online or republished should be
    treated as pre-recorded media, in principle within 14 days of the broadcast. -/
def liveRepublicationGuideline (broadcast : Date) : Date := broadcast.addDays 14

/-! ## Scope of a case (Arts. 1 and 12(3)) -/

/-- Arts. 1 and 12(3): one item of content on a website or mobile application of a body. -/
structure Case where
  /-- The body (Arts. 1(3), 1(5), 3(1)). -/
  body : Body
  /-- The platform (Arts. 1(2), 12(3)). -/
  platform : Platform
  /-- The content (Art. 1(4)). -/
  content : Content
  /-- Art. 1(5): the content relates to essential online administrative functions. -/
  essentialAdministrativeFunction : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(5): the Member State's option to exclude schools, kindergartens and nurseries removes
    this case. -/
def schoolOptionExcludes (excludesSchools : Bool) (c : Case) : Bool :=
  excludesSchools && c.body.schoolKindergartenNursery && !c.essentialAdministrativeFunction

/-- Art. 1: the case is covered by the Directive, given whether the Member State used the
    option of Art. 1(5). -/
def covered (excludesSchools : Bool) (c : Case) : Bool :=
  bodyInScope c.body && !c.content.excluded && !schoolOptionExcludes excludesSchools c

/-- Arts. 1 and 12(3): the accessibility requirements apply to the case on day `d`. -/
def requirementsApply (excludesSchools : Bool) (c : Case) (d : Date) : Bool :=
  covered excludesSchools c && decide (appliesFrom c.platform ≤ d)

/-- Art. 12(3): once the requirements apply, they keep applying. -/
theorem requirementsApply_mono (o : Bool) (c : Case) {d₁ d₂ : Date} (hd : d₁ ≤ d₂)
    (h : requirementsApply o c d₁ = true) : requirementsApply o c d₂ = true := by
  simp only [requirementsApply, Bool.and_eq_true, decide_eq_true_eq] at *
  refine ⟨h.1, ?_⟩
  have h2 : (appliesFrom c.platform).toDays ≤ d₁.toDays := h.2
  have h3 : d₁.toDays ≤ d₂.toDays := hd
  show (appliesFrom c.platform).toDays ≤ d₂.toDays
  omega

/-- Art. 1(3)(a): public service broadcasters are never covered. -/
theorem broadcaster_not_covered (o : Bool) (c : Case) (h : c.body.publicServiceBroadcasting = true) :
    covered o c = false := by
  simp [covered, bodyInScope, bodyExcluded, h]

/-- Art. 3(1): bodies outside the definition are never covered. -/
theorem other_body_not_covered (o : Bool) (c : Case) (h : c.body.kind = .other) :
    covered o c = false := by
  simp [covered, bodyInScope, BodyKind.isPublicSectorBody, h]

/-- Art. 1(3)(b): an NGO providing services essential to the public is not excluded by
    Art. 1(3). -/
theorem essential_ngo_not_excluded (b : Body) (h1 : b.publicServiceBroadcasting = false)
    (h2 : b.essentialServices = true) : bodyExcluded b = false := by
  simp [bodyExcluded, h1, h2]

/-- Art. 1(4)(c): live time-based media are never covered. -/
theorem live_not_covered (o : Bool) (c : Case) (h : c.content = .liveMedia) :
    covered o c = false := by
  simp [covered, Content.excluded, h]

/-- Art. 1(5): where the option is used, a school's content is covered only if it relates to
    essential online administrative functions. -/
theorem school_option (c : Case) (h1 : c.body.schoolKindergartenNursery = true)
    (h2 : c.essentialAdministrativeFunction = false) : covered true c = false := by
  simp [covered, schoolOptionExcludes, h1, h2]

/-- Art. 1(5): content relating to essential online administrative functions is covered whether
    or not the option is used. -/
theorem school_option_essential (c : Case) (h : c.essentialAdministrativeFunction = true) :
    covered true c = covered false c := by
  simp [covered, schoolOptionExcludes, h]

/-- Art. 1(4)(a): office files needed for active administrative processes are never excluded,
    whatever their date. -/
theorem officeFile_needed_not_excluded (p : Date) :
    (Content.officeFile p true).excluded = false := by
  simp [Content.excluded]

/-- Art. 1(4)(b): pre-recorded media published on or after 23 September 2020 are not
    excluded. -/
theorem prerecorded_late_not_excluded (p : Date) (h : prerecordedCutoff ≤ p) :
    (Content.prerecordedMedia p).excluded = false := by
  simp only [Content.excluded, decide_eq_false_iff_not]
  intro h'
  have a : p.toDays < prerecordedCutoff.toDays := h'
  have b : prerecordedCutoff.toDays ≤ p.toDays := h
  omega

/-- Art. 1(4)(h), counterexample: an archive edited after 23 September 2019 is not excluded,
    even if it is not needed for active administrative processes. -/
theorem archive_edited_late_not_excluded :
    (Content.archive false ⟨2020, 1, 15⟩).excluded = false := by decide

/-- Art. 1(4)(g): a substantial revision ends the intranet exclusion. -/
theorem intranet_revised_not_excluded (p : Date) :
    (Content.extranetIntranet p true).excluded = false := by
  simp [Content.excluded]

/-! ## Art. 4: accessibility requirements -/

/-- Art. 4: the four principles. -/
inductive Principle where
  /-- Perceivable. -/
  | perceivable
  /-- Operable. -/
  | operable
  /-- Understandable. -/
  | understandable
  /-- Robust. -/
  | robust
  deriving DecidableEq, Repr

/-- Art. 4: the list of the four principles. -/
def principles : List Principle := [.perceivable, .operable, .understandable, .robust]

/-- Art. 4: every principle is listed. -/
theorem principles_complete (p : Principle) : p ∈ principles := by
  cases p <;> decide

/-- Art. 4: the content meets the principles in `met`, and is required to meet those in
    `required`; it complies if every required principle is met. -/
def meetsArt4 (required met : List Principle) : Bool := required.all (fun p => met.contains p)

/-! ## Art. 5: disproportionate burden -/

/-- Art. 5 read with recital 39: reasons given in a disproportionate burden assessment. -/
inductive Reason where
  /-- Recital 39: an excessive organisational burden (legitimate). -/
  | excessiveOrganisationalBurden
  /-- Recital 39: an excessive financial burden (legitimate). -/
  | excessiveFinancialBurden
  /-- Recital 39: jeopardy to the body's capacity to fulfil its purpose or to publish
      information needed for or relevant to its tasks and services (legitimate). -/
  | jeopardisesCapacity
  /-- Recital 39: lack of priority (not legitimate). -/
  | lackOfPriority
  /-- Recital 39: lack of time (not legitimate). -/
  | lackOfTime
  /-- Recital 39: lack of knowledge (not legitimate). -/
  | lackOfKnowledge
  /-- Recital 39: not procuring or developing an accessible content management system (not
      legitimate). -/
  | inaccessibleContentManagementSystem
  deriving DecidableEq, Repr

/-- Art. 5 read with recital 39: the reason is legitimate. -/
def Reason.legitimate : Reason → Bool
  | .excessiveOrganisationalBurden | .excessiveFinancialBurden | .jeopardisesCapacity => true
  | _ => false

/-- Art. 5(2) and (3): the assessment of disproportionate burden. -/
structure BurdenAssessment where
  /-- Art. 5(3): the initial assessment was performed by the body concerned. -/
  performedByBody : Bool
  /-- Art. 5(2)(a): the size, resources and nature of the body were taken into account. -/
  sizeResourcesNature : Bool
  /-- Art. 5(2)(b): the estimated costs and benefits for the body against the estimated benefits
      for persons with disabilities, with the frequency and duration of use, were taken into
      account. -/
  costsAndBenefits : Bool
  /-- The reasons relied on. -/
  reasons : List Reason
  /-- Art. 5(4): the parts of the requirements that could not be complied with. -/
  parts : List Principle
  deriving DecidableEq, Repr

/-- Art. 5(1) to (3): the body may avail itself of the derogation. -/
def derogationAvailable (a : BurdenAssessment) : Bool :=
  a.performedByBody && a.sizeResourcesNature && a.costsAndBenefits &&
    a.reasons.any Reason.legitimate

/-- Art. 5(1): the principles still required "to the extent" that they impose no
    disproportionate burden. -/
def requiredPrinciples (a : BurdenAssessment) : List Principle :=
  if derogationAvailable a then principles.filter (fun p => !a.parts.contains p) else principles

/-- Art. 5 and recital 39: reasons that are not legitimate never support the derogation. -/
theorem illegitimate_reasons_fail (a : BurdenAssessment)
    (h : ∀ r ∈ a.reasons, r.legitimate = false) : derogationAvailable a = false := by
  have : a.reasons.any Reason.legitimate = false := by
    rw [List.any_eq_false]
    intro r hr
    simp [h r hr]
  simp [derogationAvailable, this]

/-- Art. 5(2)(a): without considering the size, resources and nature of the body there is no
    derogation. -/
theorem needs_size_factor (a : BurdenAssessment) (h : a.sizeResourcesNature = false) :
    derogationAvailable a = false := by
  simp [derogationAvailable, h]

/-- Art. 5(1): the derogation never adds requirements. -/
theorem required_subset (a : BurdenAssessment) (p : Principle) (h : p ∈ requiredPrinciples a) :
    p ∈ principles := by
  unfold requiredPrinciples at h
  split at h
  · exact (List.mem_filter.mp h).1
  · exact h

/-- Art. 5(1): a principle not listed in the assessment stays required. -/
theorem unlisted_stays_required (a : BurdenAssessment) (p : Principle)
    (h : a.parts.contains p = false) : p ∈ requiredPrinciples a := by
  unfold requiredPrinciples
  split
  · exact List.mem_filter.mpr ⟨principles_complete p, by simpa using h⟩
  · exact principles_complete p

/-! ## Art. 6: presumption of conformity -/

/-- Art. 6: the benchmark against which conformity is presumed. -/
inductive Benchmark where
  /-- Art. 6(1): harmonised standards whose references are published in the OJ. -/
  | harmonisedStandards
  /-- Art. 6(2): technical specifications adopted by implementing act (mobile applications). -/
  | technicalSpecifications
  /-- Art. 6(3): European standard EN 301 549 V1.1.2 (2015-04), as possibly updated under
      Art. 6(4). -/
  | en301549
  deriving DecidableEq, Repr

/-- Art. 6: what has been published or adopted (inputs; no such act was read in this run). -/
structure StandardsState where
  /-- Art. 6(1): references to harmonised standards have been published in the OJ. -/
  harmonisedReferencesPublished : Bool
  /-- Art. 6(2): the technical specifications for mobile applications have been adopted. -/
  mobileSpecificationsAdopted : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1) to (3): the benchmark that gives the presumption for a platform. -/
def presumptionBasis (s : StandardsState) : Platform → Benchmark
  | .website _ => if s.harmonisedReferencesPublished then .harmonisedStandards else .en301549
  | .mobileApp =>
    if s.harmonisedReferencesPublished then .harmonisedStandards
    else if s.mobileSpecificationsAdopted then .technicalSpecifications else .en301549

/-- Art. 6: content meeting benchmark `met` (or the parts of it covering `coveredByMet`) is
    presumed to conform with requirement `r` of Art. 4. -/
def presumed (s : StandardsState) (p : Platform) (met : Benchmark)
    (coveredByMet : List Principle) (r : Principle) : Bool :=
  met == presumptionBasis s p && coveredByMet.contains r

/-- Art. 6(1): once references are published, harmonised standards govern every platform. -/
theorem harmonised_prevails (s : StandardsState) (h : s.harmonisedReferencesPublished = true)
    (p : Platform) : presumptionBasis s p = .harmonisedStandards := by
  cases p <;> simp [presumptionBasis, h]

/-- Art. 6(2) and (3): technical specifications never serve websites. -/
theorem website_no_specifications (s : StandardsState) (d : Date) :
    presumptionBasis s (.website d) ≠ .technicalSpecifications := by
  cases s with
  | mk h t => cases h <;> simp [presumptionBasis]

/-- Art. 6(3), second subparagraph: EN 301 549 serves mobile applications only absent both
    harmonised references and technical specifications. -/
theorem mobile_en301549_iff (s : StandardsState) :
    presumptionBasis s .mobileApp = .en301549 ↔
      s.harmonisedReferencesPublished = false ∧ s.mobileSpecificationsAdopted = false := by
  cases s with
  | mk h t => cases h <;> cases t <;> simp [presumptionBasis]

/-- Art. 6: no presumption for a requirement the benchmark does not cover. -/
theorem presumption_limited (s : StandardsState) (p : Platform) (m : Benchmark)
    (cs : List Principle) (r : Principle) (h : cs.contains r = false) :
    presumed s p m cs r = false := by
  simp only [presumed, h, Bool.and_false]

/-! ## Art. 7: accessibility statement -/

/-- Arts. 5(4) and 7(1): the accessibility statement (qualitative elements as inputs). -/
structure Statement where
  /-- Art. 7(1): detailed, comprehensive and clear, and regularly updated. -/
  detailedAndUpdated : Bool
  /-- Art. 7(1): in an accessible format. -/
  accessibleFormat : Bool
  /-- Art. 7(1) and (2): using the model accessibility statement. -/
  usesModel : Bool
  /-- Art. 7(1): for a website, published on the relevant website; for a mobile application,
      available on the website of the body that developed it or alongside other information
      available when downloading it. -/
  properlyPlaced : Bool
  /-- Art. 7(1)(a): explanation of the inaccessible parts, the reasons and, where appropriate,
      accessible alternatives. -/
  explainsInaccessible : Bool
  /-- Art. 7(1)(b): description of and link to a feedback mechanism, for notifying failures and
      requesting information excluded under Arts. 1(4) and 5. -/
  feedbackMechanism : Bool
  /-- Art. 7(1)(c): link to the enforcement procedure of Art. 9. -/
  enforcementLink : Bool
  /-- Art. 5(4): explanation of the parts not complied with because of disproportionate
      burden. -/
  explainsBurden : Bool
  /-- Art. 5(4): accessible alternatives provided. -/
  accessibleAlternatives : Bool
  deriving DecidableEq, Repr

/-- Arts. 5(4) and 7(1): the statement complies, given whether the body relies on Art. 5 and
    whether accessible alternatives are appropriate. -/
def statementCompliant (reliesOnArt5 alternativesAppropriate : Bool) (s : Statement) : Bool :=
  s.detailedAndUpdated && s.accessibleFormat && s.usesModel && s.properlyPlaced &&
    s.explainsInaccessible && s.feedbackMechanism && s.enforcementLink &&
    (!reliesOnArt5 || (s.explainsBurden && (!alternativesAppropriate || s.accessibleAlternatives)))

/-- Art. 7(1)(c): a statement without a link to the enforcement procedure never complies. -/
theorem statement_needs_enforcement_link (r a : Bool) (s : Statement)
    (h : s.enforcementLink = false) : statementCompliant r a s = false := by
  simp [statementCompliant, h]

/-- Art. 5(4): relying on the derogation adds a duty to explain it. -/
theorem reliance_needs_explanation (a : Bool) (s : Statement) (h : s.explainsBurden = false) :
    statementCompliant true a s = false := by
  simp [statementCompliant, h]

/-! ## Art. 8: monitoring and reporting -/

/-- Art. 8(3)(a) to (f): elements of the monitoring methodology. -/
inductive MethodologyElement where
  /-- (a) periodicity and sampling of websites and applications. -/
  | periodicityAndSampling
  /-- (b) sampling of web pages and their content. -/
  | webPageSampling
  /-- (c) content of mobile applications to be tested. -/
  | appContent
  /-- (d) how compliance or non-compliance is demonstrated. -/
  | demonstration
  /-- (e) mechanism to provide data for correcting deficiencies. -/
  | correctionData
  /-- (f) arrangements for automatic, manual and usability tests. -/
  | testArrangements
  deriving DecidableEq, Repr

/-- Art. 8(3): the six elements the methodology shall include. -/
def methodologyElements : List MethodologyElement :=
  [.periodicityAndSampling, .webPageSampling, .appContent, .demonstration, .correctionData,
   .testArrangements]

/-- Arts. 8(4) and 8(5): elements of a Member State report. -/
inductive ReportElement where
  /-- Art. 8(4): outcome of the monitoring including the measurement data (Art. 3(8)). -/
  | monitoringOutcome
  /-- Art. 8(4): use of the enforcement procedure of Art. 9. -/
  | enforcementUse
  /-- Art. 8(5)(a): stakeholder consultation mechanisms. -/
  | stakeholderConsultation
  /-- Art. 8(5)(b): procedures to make policy developments public. -/
  | policyPublicity
  /-- Art. 8(5)(c): experiences and findings from implementing the conformity rules. -/
  | implementationFindings
  /-- Art. 8(5)(d): training and awareness-raising. -/
  | trainingAwareness
  deriving DecidableEq, Repr

/-- Arts. 8(4) and 8(5): the elements of the report of cycle `n` (0 for the first); the Art. 7
    elements of Art. 8(5) are in the first report, and later only where significant changes were
    made. -/
def reportElements (n : Nat) (significantChanges : Bool) : List ReportElement :=
  [.monitoringOutcome, .enforcementUse] ++
    (if n = 0 || significantChanges then
      [.stakeholderConsultation, .policyPublicity, .implementationFindings, .trainingAwareness]
    else [])

/-- Art. 8(4): every report covers the monitoring outcome and the enforcement procedure. -/
theorem report_core (n : Nat) (s : Bool) :
    ReportElement.monitoringOutcome ∈ reportElements n s ∧
      ReportElement.enforcementUse ∈ reportElements n s := by
  simp [reportElements]

/-- Art. 8(5): the first report always has six elements. -/
theorem first_report_full (s : Bool) : (reportElements 0 s).length = 6 := by
  cases s <;> decide

/-! ## Art. 9: enforcement procedure -/

/-- Art. 9(1): the national enforcement procedure (qualitative elements as inputs). -/
structure EnforcementProcedure where
  /-- Adequate and effective, covering Arts. 4, 5 and 7(1). -/
  adequateAndEffective : Bool
  /-- Handles notifications and requests under Art. 7(1)(b) (e.g. through an ombudsman). -/
  handlesFeedback : Bool
  /-- Reviews the Art. 5 assessment. -/
  reviewsBurdenAssessment : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1): the procedure meets the Directive. -/
def EnforcementProcedure.compliant (e : EnforcementProcedure) : Bool :=
  e.adequateAndEffective && e.handlesFeedback && e.reviewsBurdenAssessment

/-! ## Art. 11: implementing acts and committee procedures -/

/-- Arts. 6(2), 7(2), 8(2) and 8(6): the implementing acts. -/
inductive ImplementingAct where
  /-- Art. 6(2): technical specifications for mobile applications. -/
  | mobileSpecifications
  /-- Art. 7(2): model accessibility statement. -/
  | modelStatement
  /-- Art. 8(2): monitoring methodology. -/
  | monitoringMethodology
  /-- Art. 8(6): reporting arrangements. -/
  | reportingArrangements
  deriving DecidableEq, Repr

/-- Art. 11(2) and (3): the committee procedures of Regulation (EU) No 182/2011. -/
inductive Procedure where
  /-- Art. 11(2): Art. 4 of Regulation 182/2011. -/
  | advisory
  /-- Art. 11(3): Art. 5 of Regulation 182/2011. -/
  | examination
  deriving DecidableEq, Repr

/-- Arts. 6(2), 7(2), 8(2), 8(6) and 11: the procedure for each implementing act. -/
def ImplementingAct.procedure : ImplementingAct → Procedure
  | .modelStatement => .advisory
  | _ => .examination

/-- Art. 7(2): only the model statement follows the advisory procedure. -/
theorem advisory_iff (a : ImplementingAct) : a.procedure = .advisory ↔ a = .modelStatement := by
  cases a <;> simp [ImplementingAct.procedure]

/-! ## Art. 2: minimum harmonisation -/

/-- Art. 2: a national measure going beyond the minimum requirements is allowed if it conforms
    with Union law. -/
def nationalMeasureAllowed (conformsWithUnionLaw : Bool) : Bool := conformsWithUnionLaw

/-! ## Relation to the European Accessibility Act (Directive (EU) 2019/882) -/

/-- EAA Art. 2(4) and Art. 1(4) of this Directive: the shared types of excluded content. -/
def toEAA : Content → Option EuLaw.Consumer.Accessibility.WebContent
  | .officeFile p _ => some (.officeFile p)
  | .prerecordedMedia p => some (.prerecordedMedia p)
  | .onlineMap n e => some (.onlineMap n e)
  | .thirdParty c => some (.thirdParty c)
  | _ => none

/-- Art. 1(4)(d) and (e): the map and third-party exclusions read the same under both acts. -/
theorem map_thirdParty_agree (n e c : Bool) :
    ((toEAA (.onlineMap n e)).map EuLaw.Consumer.Accessibility.WebContent.excluded =
        some (Content.onlineMap n e).excluded) ∧
      ((toEAA (.thirdParty c)).map EuLaw.Consumer.Accessibility.WebContent.excluded =
        some (Content.thirdParty c).excluded) := by
  cases n <;> cases e <;> cases c <;> decide

/-- Art. 1(4)(a): an office file published in 2020 is excluded under the EAA (cut-off
    28 June 2025) but not under this Directive (cut-off 23 September 2018). -/
theorem officeFile_eaa_differs :
    EuLaw.Consumer.Accessibility.WebContent.excluded (.officeFile ⟨2020, 3, 1⟩) = true ∧
      (Content.officeFile ⟨2020, 3, 1⟩ false).excluded = false := by decide

/-- Art. 1(4)(a): an old office file needed for active administrative processes is excluded
    under the EAA, which has no such proviso, but not under this Directive. -/
theorem officeFile_needed_differs :
    EuLaw.Consumer.Accessibility.WebContent.excluded (.officeFile ⟨2017, 3, 1⟩) = true ∧
      (Content.officeFile ⟨2017, 3, 1⟩ true).excluded = false := by decide

/-! ## Non-vacuity -/

/-- Arts. 1, 3(1) and 12(3)(a), non-vacuity: a municipality's website first published in
    2019 is covered from 23 September 2019, not the day before. -/
theorem municipal_website_witness :
    requirementsApply false ⟨{ kind := .localAuthority }, .website ⟨2019, 1, 10⟩, .other, false⟩
        ⟨2019, 9, 23⟩ = true ∧
      requirementsApply false ⟨{ kind := .localAuthority }, .website ⟨2019, 1, 10⟩, .other, false⟩
        ⟨2019, 9, 22⟩ = false := by decide

/-- Art. 15 of 32016L2102: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art15Addressees : List String := ["Member States"]

end EuLaw.Digital.WebAccessibility

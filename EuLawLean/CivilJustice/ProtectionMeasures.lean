import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026

/-!
# Regulation (EU) No 606/2013 on mutual recognition of protection measures in civil matters

Source: <https://eur-lex.europa.eu/eli/reg/2013/606/oj>. Consolidation 02013R0606-20250501,
<https://eur-lex.europa.eu/eli/reg/2013/606/2025-05-01/eng>, checked on 12 December 2026.
Regulation (EU) 2023/2844 amended the service rules in Arts. 8 and 11. The rules modelled
here concern the civil measure itself and its use in another participating Member State.

Ireland and the UK participated; Denmark did not (recitals 40 and 41). For recognition
between the UK and a participating Member State, Withdrawal Agreement Art. 67(3)(f)
preserves certificates actually issued before the transition ended on 31 December 2020
(Art. 126, CELEX 02020W/TXT-20260203, checked on CELLAR,
<https://eur-lex.europa.eu/eli/treaty/withd_2020/sign/eng>). The cutoff was midnight in
Brussels, 23:00 in London (European Union (Withdrawal Agreement) Act 2020, s. 39(1),
<https://www.legislation.gov.uk/ukpga/2020/1/section/39>).
Where local dates differ, supply the Brussels day relative to the date of issue on the
certificate. Its own date remains the starting point for the twelve months. The UK route
models the EU and Withdrawal Agreement rules, independently of any unilateral recognition
under national law. The territorial extensions of Withdrawal Agreement Art. 3 are not
classified. Whether a measure falls within the family-law exclusion of Art. 2(3) is an input:
Regulation (EU) 2019/1111, Arts. 100 and 104, succeeds Regulation (EC) No 2201/2003
subject to the transitional rules.

For Art. 4(3)-(4), the issuing authority records the expiry date on the certificate
(Art. 7(h); Implementing Regulation (EU) No 939/2014, Annex I, fields 5, 11 and 12,
<https://eur-lex.europa.eu/eli/reg_impl/2014/939/oj>). We assume valid civil dates and count from the
issue date, inclusive, through the corresponding calendar date twelve months later, inclusive.
If that day is missing, we use the last day of the month. We do not roll this limit forward
for weekends or public holidays. The act and form do not specify those boundary conventions.
An earlier certified expiry or loss of enforceability in the State of origin cuts off the effect.

The model does not assess national execution procedure, address notification, rectification,
adjustment or translation practice, or the subsequent Art. 14 certificate. An existing
certificate and the underlying measure's current enforceability are facts at the date of use.
-/

namespace EuLaw.CivilJustice.ProtectionMeasures

open EuLaw.Time EuLaw.Institutions

/-- Art. 22: entry into force on the twentieth day following publication in OJ L 181, 29 June 2013. -/
def entryIntoForce : Date := OfficialJournal.entryIntoForce ⟨2013, 6, 29⟩ none

/-- Art. 22: applicable to orders made from this date, including proceedings begun earlier. -/
def applicationDate : Date := ⟨2015, 1, 11⟩

/-- Art. 3(5)-(6) and Withdrawal Agreement Art. 67(3)(f): the State of origin or the
    State addressed. The default type of an order remains the existing EU-27 MemberState. -/
inductive RecognitionState where
  | member (state : MemberState)
  | unitedKingdom
  deriving DecidableEq, Repr

/-- Withdrawal Agreement Arts. 67(3)(f) and 126: the Brussels day of actual issue relative
    to the local issue date on the certificate. Supply the actual difference when use of the
    local date would place the certificate on the other side of midnight in Brussels. -/
inductive BrusselsIssueDay where
  | previous | same | next
  deriving DecidableEq, Repr

/-- Withdrawal Agreement Art. 126: last Brussels calendar day of the transition. -/
def transitionEnd : Date := ⟨2020, 12, 31⟩

/-- Withdrawal Agreement Art. 67(3)(f): test the actual issue time against the cutoff, using
    the Brussels day. Each admissible offset differs from the certificate date by at most a day. -/
def BrusselsIssueDay.beforeCutoff (offset : BrusselsIssueDay) (issued : Date) : Bool :=
  let day := match offset with
    | .previous => issued.toDays - 1
    | .same => issued.toDays
    | .next => issued.toDays + 1
  decide (day ≤ transitionEnd.toDays)

/-- Art. 2(1)-(2), recitals 40-41 and Withdrawal Agreement Art. 67(3)(f): a UK route in
    either direction needs a certificate issued after or on the order date and before cutoff.
    For a UK issuer, Brussels cannot be on the previous calendar day. Two distinct
    participating EU-27 States use the ordinary route at any issue date. -/
def RecognitionState.crossBorder (origin addressed : RecognitionState) (ordered : Date)
    (issued : Option Date) (brusselsDay : BrusselsIssueDay) : Bool :=
  match origin, addressed with
  | .member a, .member b => a != b && a != .denmark && b != .denmark
  | .unitedKingdom, .member s | .member s, .unitedKingdom =>
    s != .denmark && (origin != .unitedKingdom || brusselsDay != .previous) &&
      issued.any (fun d => decide (ordered ≤ d) && brusselsDay.beforeCutoff d)
  | .unitedKingdom, .unitedKingdom => false

/-- Art. 2(2): neither route provides domestic recognition. -/
theorem RecognitionState.domestic (s : RecognitionState) (d : Date) (issued : Option Date)
    (offset : BrusselsIssueDay) : s.crossBorder s d issued offset = false := by
  cases s <;> simp [RecognitionState.crossBorder]

/-- Art. 3(1)(a)-(c): the qualifying obligations, each of which can be a prohibition or
    a restriction. The location category refers to places the protected person lives, works,
    regularly visits or stays; proximity refers to a prescribed minimum distance. -/
inductive ProtectiveObligation where
  | enteringPlace | contact | proximity
  deriving DecidableEq, Repr

/-- Art. 3(4): courts qualify directly. For another authority, designation with competence,
    impartiality guarantees, judicial review and equivalent force and effects are cumulative. -/
inductive IssuingAuthority where
  | judicial
  | other (designatedCompetent impartial judicialReview equivalentEffects : Bool)
  deriving DecidableEq, Repr

/-- Art. 3(4): whether the issuing body meets the institutional requirements. -/
def IssuingAuthority.qualifies : IssuingAuthority → Bool
  | .judicial => true
  | .other designated impartial review equivalent => designated && impartial && review && equivalent

/-- Arts. 2, 3 and 22: facts for a civil protection order and a request for recognition.
    The list contains only qualifying obligations. The risk concerns the protected person's
    physical or psychological integrity, and both persons must be natural persons. -/
structure Measure where
  origin : MemberState
  ordered : Date
  authority : IssuingAuthority
  civilMatter : Bool
  familyRegulationApplies : Bool
  lawfulUnderOriginLaw : Bool
  bothNaturalPersons : Bool
  protectsIntegrityAtRisk : Bool
  obligations : List ProtectiveObligation
  deriving DecidableEq, Repr

/-- Arts. 2 and 3, Withdrawal Agreement Art. 67(3)(f): the same findings for a measure
    whose origin can also be the UK. The EU-27 record and its constructor remain available. -/
structure CertificateMeasure where
  origin : RecognitionState
  ordered : Date
  authority : IssuingAuthority
  civilMatter : Bool
  familyRegulationApplies : Bool
  lawfulUnderOriginLaw : Bool
  bothNaturalPersons : Bool
  protectsIntegrityAtRisk : Bool
  obligations : List ProtectiveObligation
  deriving DecidableEq, Repr

/-- Arts. 2 and 3: keep all of the ordinary measure's findings when invoking a certificate. -/
def Measure.forCertificate (m : Measure) : CertificateMeasure :=
  { m with origin := .member m.origin }

/-- Art. 2(1)-(3), Art. 3(1)-(4), Art. 22 and recital 41: eligible protection measure
    claimed in another participating Member State, classified by the date it was ordered. -/
def CertificateMeasure.inScopeAtIssue (m : CertificateMeasure)
    (addressed : RecognitionState) (issued : Option Date := none) (brusselsDay : BrusselsIssueDay := .same) : Bool :=
  decide (applicationDate ≤ m.ordered) &&
    m.origin.crossBorder addressed m.ordered issued brusselsDay &&
    m.civilMatter && !m.familyRegulationApplies &&
    m.authority.qualifies && m.lawfulUnderOriginLaw && m.bothNaturalPersons &&
    m.protectsIntegrityAtRisk && !m.obligations.isEmpty

/-- Art. 2: the ordinary EU-27 scope test, independent of certificate issue date. -/
def Measure.inScope (m : Measure) (addressed : MemberState) : Bool :=
  m.forCertificate.inScopeAtIssue (.member addressed)

/-- Art. 2(2): seeking recognition in the State of origin is always outside this mechanism. -/
theorem domestic_outside_scope (m : Measure) : m.inScope m.origin = false := by
  simp [Measure.inScope, Measure.forCertificate, CertificateMeasure.inScopeAtIssue, RecognitionState.domestic]

/-- Art. 6(1)-(3): notice of the measure, defence rights on default, and the opportunity to
    challenge an ex parte measure under the law of the State of origin. Timely notice of the
    proceedings in default includes service or equivalent information sufficient for a defence. -/
structure CertificateSafeguards where
  measureNotified : Bool
  orderedInDefault : Bool
  timelyOpportunityToDefend : Bool
  exParte : Bool
  rightToChallenge : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1) and Art. 6(1)-(3): for a measure in scope, issue the standard certificate on
    request by the protected person when every applicable procedural safeguard was met. -/
def mustIssueCertificate (requestedByProtectedPerson : Bool) (s : CertificateSafeguards) : Bool :=
  requestedByProtectedPerson && s.measureNotified &&
    (!s.orderedInDefault || s.timelyOpportunityToDefend) && (!s.exParte || s.rightToChallenge)

/-- Art. 6(1): the right to challenge an ex parte order cannot dispense with notice of
    the order itself. -/
theorem no_certificate_before_notice (requested : Bool) (s : CertificateSafeguards)
    (h : s.measureNotified = false) : mustIssueCertificate requested s = false := by
  simp [mustIssueCertificate, h]

/-- Art. 4(2)(a)-(c): materials supplied when invoking an existing measure. The language
    requirement covers any necessary transliteration or translation conforming to Art. 16. -/
structure InvocationDocuments where
  authenticCopy : Bool
  validOriginCertificate : Bool
  languageConversionNeeded : Bool
  compliantLanguageConversion : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2) and Art. 15: the copy and certificate suffice if no language conversion is
    needed. No legalisation or equivalent formality is required. -/
def InvocationDocuments.complete (d : InvocationDocuments) : Bool :=
  d.authenticCopy && d.validOriginCertificate && (!d.languageConversionNeeded || d.compliantLanguageConversion)

/-- Art. 4(3)-(4), Art. 7(g)-(h): maximum expiry of recognition effects, in day
    numbers, under the calendar assumption above. The original order may end earlier; an
    order of indefinite duration still has a twelve-month recognition limit. -/
def calendarExpiry (issued : Date) (lastEnforceable : Option Date) : Nat :=
  let anniversary := (issued.addMonths 12).toDays
  match lastEnforceable with
  | none => anniversary
  | some last => min anniversary last.toDays

/-- Art. 4(3)-(4): the earlier end of a finite original order caps the calendar calculation. -/
theorem calendarExpiry_le_originEnd (issued last : Date) :
    calendarExpiry issued (some last) ≤ last.toDays := Nat.min_le_right _ _

/-- Art. 4(4): a longer or indefinite order cannot extend the twelve-month calendar calculation. -/
theorem calendarExpiry_le_anniversary (issued : Date) (last : Option Date) :
    calendarExpiry issued last ≤ (issued.addMonths 12).toDays := by
  cases last with
  | none => exact Nat.le_refl _
  | some _ => exact Nat.min_le_left _ _

/-- Art. 4(3)-(4) and Art. 7(c), (h): issuance date and expiry of the recognition effects
    as stated in fields 5 and 12 of an existing, valid standard certificate. -/
structure CertificatePeriod where
  issued : Date
  certifiedExpiry : Date
  deriving DecidableEq, Repr

/-- Art. 4(3)-(4): recognition ends at the earlier of the statutory calendar limit and the
    date recorded on the certificate, and only operates while the obligation is enforceable in
    the State of origin. A late date in field 12 cannot enlarge the statutory period. -/
def CertificatePeriod.effectiveOn (p : CertificatePeriod) (day : Date) (originEnforceable : Bool) :
    Bool := originEnforceable &&
    decide (p.issued ≤ day ∧ day.toDays ≤ calendarExpiry p.issued (some p.certifiedExpiry))

/-- Arts. 12 and 13: objections raised about a particular effect of recognition. The last two
    objections are included to distinguish them from the two statutory refusal grounds. -/
inductive Objection where
  | manifestPublicPolicyConflict | irreconcilableJudgment | noDomesticEquivalent | meritsDisagreement
  deriving DecidableEq, Repr

/-- Art. 13(1)-(3) and Art. 12: refusal to the extent of either ground, on application by the
    person causing the risk to the designated court of the State addressed. A conflicting
    judgment must have been given or recognised there. No review of the merits is available. -/
def refusalRequired (appliedByRiskPersonToDesignatedCourt : Bool) (objections : List Objection) : Bool :=
  appliedByRiskPersonToDesignatedCourt &&
    (objections.contains .manifestPublicPolicyConflict || objections.contains .irreconcilableJudgment)

/-- Art. 13(1)-(3): the two grounds exhaust refusal on an application to the designated court. -/
theorem refusalRequired_iff (applied : Bool) (objections : List Objection) :
    refusalRequired applied objections = true ↔ applied = true ∧
      (.manifestPublicPolicyConflict ∈ objections ∨ .irreconcilableJudgment ∈ objections) := by
  simp [refusalRequired]

/-- Art. 4(1)-(4), Arts. 12 and 13: whether the protected person can invoke a given effect
    of an obligation imposed by the order, without special recognition proceedings or a declaration of enforceability.
    The refusal grounds and current enforceability are assessed for that effect, so a ground
    affecting one obligation need not prevent recognition of another. National enforcement
    procedure remains governed by the law of the State addressed under Art. 4(5). -/
def canInvokeCertificateEffect (m : CertificateMeasure)
    (obligation : ProtectiveObligation) (addressed : RecognitionState)
    (documents : InvocationDocuments)
    (period : CertificatePeriod) (day : Date) (originEnforceable appliedForRefusal : Bool)
    (objections : List Objection) (brusselsDay : BrusselsIssueDay := .same) : Bool :=
  m.inScopeAtIssue addressed (some period.issued) brusselsDay && m.obligations.contains obligation && documents.complete &&
    period.effectiveOn day originEnforceable && !refusalRequired appliedForRefusal objections

/-- Art. 4(4): successful invocation is impossible after the twelve-month calendar limit,
    even when the certificate records a later expiry. -/
theorem certificateEffect_le_anniversary {m : CertificateMeasure}
    {obligation : ProtectiveObligation} {addressed : RecognitionState} {documents : InvocationDocuments} {period : CertificatePeriod}
    {day : Date} {enforceable applied : Bool} {objections : List Objection}
    {brusselsDay : BrusselsIssueDay}
    (h : canInvokeCertificateEffect m obligation addressed documents period day enforceable applied objections brusselsDay = true) :
    day.toDays ≤ (period.issued.addMonths 12).toDays := by
  simp only [canInvokeCertificateEffect, CertificatePeriod.effectiveOn, Bool.and_eq_true,
    decide_eq_true_eq] at h
  obtain ⟨⟨_, _, _, withinExpiry⟩, _⟩ := h
  exact Nat.le_trans withinExpiry (calendarExpiry_le_anniversary _ _)

/-- Withdrawal Agreement Art. 67(3)(f): any UK route requires timely actual issue. -/
theorem RecognitionState.uk_requires_timely_issue (origin addressed : RecognitionState)
    (ordered issued : Date) (offset : BrusselsIssueDay)
    (uk : origin = .unitedKingdom ∨ addressed = .unitedKingdom)
    (h : origin.crossBorder addressed ordered (some issued) offset = true) :
    offset.beforeCutoff issued = true := by
  cases origin <;> cases addressed <;> simp_all [RecognitionState.crossBorder]

/-- Withdrawal Agreement Art. 67(3)(f) and Art. 4(4) of the Regulation: no UK route under
    this saving can have recognition effects after 1 January 2022. A certificate issued to
    the east of Brussels in the last hour could bear the local date 1 January 2021. -/
theorem uk_effect_ends_by_2022 {m : CertificateMeasure} {addressed : RecognitionState}
    {docs : InvocationDocuments} {period : CertificatePeriod} {day : Date}
    {obligation : ProtectiveObligation} {enforceable applied : Bool} {objections : List Objection}
    {offset : BrusselsIssueDay} (valid : period.issued.Valid)
    (uk : m.origin = .unitedKingdom ∨ addressed = .unitedKingdom)
    (h : canInvokeCertificateEffect m obligation addressed docs period day enforceable applied
      objections offset = true) : day ≤ ⟨2022, 1, 1⟩ := by
  have route : m.origin.crossBorder addressed m.ordered (some period.issued) offset = true := by
    simp only [canInvokeCertificateEffect, CertificateMeasure.inScopeAtIssue, Bool.and_eq_true] at h
    grind
  have cutoff := RecognitionState.uk_requires_timely_issue _ _ _ _ _ uk route
  have lastIssue : period.issued ≤ (⟨2021, 1, 1⟩ : Date) := by
    change period.issued.toDays ≤ _
    have hn : (⟨2021, 1, 1⟩ : Date).toDays = transitionEnd.toDays + 1 := by decide
    rw [hn]
    cases offset <;> simp only [BrusselsIssueDay.beforeCutoff, decide_eq_true_eq] at cutoff <;> omega
  exact Nat.le_trans (certificateEffect_le_anniversary h)
    (Date.addMonths_mono valid (by decide) lastIssue 12)

/-- Arts. 4, 12 and 13: ordinary EU-27 invocation on the same per-obligation terms. -/
def canInvokeEffect (m : Measure) (obligation : ProtectiveObligation) (addressed : MemberState)
    (documents : InvocationDocuments) (period : CertificatePeriod) (day : Date)
    (originEnforceable appliedForRefusal : Bool) (objections : List Objection) : Bool :=
  canInvokeCertificateEffect m.forCertificate obligation (.member addressed) documents period day
    originEnforceable appliedForRefusal objections

/-- Art. 4(4): every successful EU-27 invocation falls within the statutory anniversary. -/
theorem canInvokeEffect_le_anniversary {m : Measure} {obligation : ProtectiveObligation}
    {addressed : MemberState} {documents : InvocationDocuments} {period : CertificatePeriod}
    {day : Date} {enforceable applied : Bool} {objections : List Objection}
    (h : canInvokeEffect m obligation addressed documents period day enforceable applied objections = true) :
    day.toDays ≤ (period.issued.addMonths 12).toDays :=
  certificateEffect_le_anniversary h

/-! ### Art. 20 of 32013R0606: committee procedure -/

/-- Art. 20(1) of 32013R0606: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art20Committee : String := "a committee"

/-- Art. 20(2) of 32013R0606: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art20ExaminationProcedure : Bool := true

/-- Art. 20(2) of 32013R0606: no provision that a missing opinion bars adoption. -/
def art20NoOpinionBars : Bool := false

end EuLaw.CivilJustice.ProtectionMeasures

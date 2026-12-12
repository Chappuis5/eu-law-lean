/-!
# Directive 92/43/EEC (Habitats Directive): Natura 2000 sites and Art. 6(3) and (4)

Source: <https://eur-lex.europa.eu/eli/dir/1992/43/oj>. Consolidated version 01992L0043-20250714 (14 July 2025), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/01992L0043-20250714>). Amended by the 1994 and
2003 Acts of Accession, Directive 97/62/EC, Regulation (EC) No 1882/2003, Directive 2006/105/EC,
Directive 2013/17/EU and Directive (EU) 2025/1237 (wolf, Annexes IV and V only). Arts. 3 to 7
have not been amended since 1992 (Art. 4(2) carries the "nine" biogeographical regions of 2013/17).
Birds Directive 2009/147/EC: consolidated version 02009L0147-20190626 (last amended by
Regulation (EU) 2019/1010, reporting only); Art. 4 unchanged.

Status on 10 December 2026: no amendment of Arts. 3 to 7 is in force. Pending proposal, not
modelled: the Commission proposal for a Regulation on speeding up environmental assessments,
COM(2025) 984 of 10 December 2025 (procedure 2025/0391(COD), "environmental omnibus"), covers
appropriate assessments under Art. 6(3) of this Directive and Art. 4 of the Birds Directive (and
in a Council Presidency compromise of 9 June 2026 also amends Art. 12 of this Directive and
Art. 5 of the Birds Directive, redefining "deliberate"). The European Parliament adopted its
position in plenary in late November 2026; trilogues are pending.

* Art. 3(1): Natura 2000 is the coherent European ecological network of special areas of
  conservation (SAC) together with the special protection areas (SPA) classified under the
  Birds Directive.
* Art. 4(1): each Member State proposes a list of sites (here "proposed SCI", pSCI).
  Art. 4(2): the Commission adopts the list of sites of Community importance (SCI), identifying
  those hosting priority natural habitat types or priority species. Art. 4(4): the Member State
  designates an SCI as an SAC as soon as possible and within six years at most.
  Art. 4(5): as soon as a site is on the Union list it is subject to Art. 6(2), (3) and (4).
* Art. 5(4): during the bilateral consultation on a site omitted from the national list
  (hosting a priority habitat or species), the site is subject to Art. 6(2) only.
* Art. 6(2): avoid deterioration and significant disturbance in the SACs.
* Art. 6(3): any plan or project not directly connected with or necessary to the management of
  the site but likely to have a significant effect thereon, either individually or in
  combination with other plans or projects, is subject to appropriate assessment of its
  implications for the site in view of its conservation objectives; the competent authorities
  agree to it only after having ascertained that it will not adversely affect the integrity of
  the site.
* Art. 6(4), first subparagraph: if, in spite of a negative assessment and in the absence of
  alternative solutions, a plan or project must nevertheless be carried out for imperative
  reasons of overriding public interest (IROPI), including those of a social or economic nature,
  the Member State takes all compensatory measures necessary to ensure that the overall
  coherence of Natura 2000 is protected, and informs the Commission of them.
* Art. 6(4), second subparagraph: where the site hosts a priority natural habitat type and/or a
  priority species, the only considerations which may be raised are human health or public
  safety, beneficial consequences of primary importance for the environment or, further to an
  opinion from the Commission, other IROPI.
* Art. 7: Art. 6(2) to (4) replace the first sentence of Art. 4(4) of the Birds Directive for
  SPAs, from classification.

Case law encoded:
* C-127/02 Waddenzee (Grand Chamber, 7 September 2004): an appropriate assessment is required
  if a significant effect "cannot be excluded, on the basis of objective information"; the
  authority authorises only if it has made certain that the integrity is not adversely affected,
  "where no reasonable scientific doubt remains as to the absence of such effects".
* C-323/17 People Over Wind (12 April 2018): mitigation measures may not be taken into account at
  the screening stage.
* C-521/12 Briels (15 May 2014): compensatory measures are not mitigation; a plan relying on
  them to conclude that integrity is not affected falls under Art. 6(4), not 6(3).
* Joined Cases C-27/25 and C-356/25, Knocknamona (16 July 2026), paras 60-66, 75-84:
  the appropriate assessment of an SPA requires previously adopted objectives specific to
  it. Management and objective geographical exclusion may be established without them.
  Within the area potentially affected, significance must be assessed against those objectives.
  <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62025CJ0027>
* C-304/05 Commission v Italy, paras 81-84: Art. 6(4) requires prior assessment of
  the implications in light of the site's objectives, with the damage precisely identified.
  <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62005CJ0304>
* C-117/03 Dragaggi (13 January 2005): proposed sites not yet on the Union list are not subject
  to Art. 6(3) and (4) (they require appropriate protective measures).

RED III: Art. 16f of Directive (EU) 2018/2001, inserted by Directive (EU) 2023/2413, requires
Member States to presume that renewable energy plants, their grid connection, the grid and
storage are "in the overriding public interest and serving public health and safety" when
balancing interests for Art. 6(4) and Art. 16(1)(c) of this Directive and Art. 9(1)(a) of the
Birds Directive (Member States may restrict this territorially or by technology). Modelled by
`Reason.ofRenewablePresumption`.

Assumptions:
* Facts are inputs: whether a significant effect can be excluded on objective information,
  whether reasonable scientific doubt remains after the assessment, whether alternatives exist,
  whether the reasons are imperative and overriding, whether compensation is sufficient.
* The operative ruling in Knocknamona concerns an SPA. Its Art. 6(3) reasoning on protected
  sites (paras 60-66, 74-83) is applied here to all sites already subject to Art. 6(3).
  Each site/project pair is assessed separately. Findings on significance and integrity
  refer to the site's objectives once adopted. Prior adoption of site-specific objectives
  and prior identification of the damage for an asserted derogation are explicit factual inputs.
* `hostsPriority` is read as "the site hosts a priority habitat type or priority species that
  the plan or project affects" (Commission guidance, Managing Natura 2000 sites, C(2018) 7621,
  Section 3.7.4); SPAs host no priority bird species as such, since the Birds Directive has no
  priority category, but an SPA may overlap an SCI that does.
* Informing the Commission of compensatory measures is an obligation following authorisation,
  not a condition of it; it is recorded separately (`informCommission`).

Not modelled: Art. 6(1) conservation measures; the content of the appropriate assessment;
public participation ("if appropriate"); Art. 10 landscape features.
-/

namespace EuLaw.Environment.Natura2000

/-! ## Sites -/

/-- The status of an area under Arts. 4 and 5 of the Habitats Directive and Art. 4 of the
    Birds Directive. -/
inductive SiteStatus where
  /-- On the national list of Art. 4(1), not yet on the Union list (proposed SCI). -/
  | proposedSCI
  /-- Subject of the Art. 5 bilateral consultation or a pending Council decision. -/
  | art5Consultation
  /-- Site of Community importance, on the Union list of Art. 4(2). -/
  | sci
  /-- Special area of conservation, designated under Art. 4(4). -/
  | sac
  /-- Special protection area classified under Art. 4(1) or (2) of the Birds Directive. -/
  | spa
  deriving DecidableEq, Repr

/-- Art. 3(1): part of the Natura 2000 network (SACs, SCIs pending designation, and SPAs). -/
def SiteStatus.inNatura2000 : SiteStatus → Bool
  | .sci | .sac | .spa => true
  | _ => false

/-- Art. 4(5) (SCIs and SACs), Art. 5(4) (consultation sites), Art. 6(2) (SACs) and Art. 7
    (SPAs): the general duty to avoid deterioration applies. -/
def SiteStatus.art6_2Applies : SiteStatus → Bool
  | .proposedSCI => false
  | _ => true

/-- Art. 4(5) and Art. 7: Art. 6(3) and (4) apply to SCIs, SACs and SPAs; not to proposed
    sites (Dragaggi) nor to Art. 5 consultation sites (Art. 5(4): Art. 6(2) only). -/
def SiteStatus.art6_3Applies : SiteStatus → Bool
  | .sci | .sac | .spa => true
  | _ => false

/-- A Natura 2000 site. -/
structure Site where
  name : String
  status : SiteStatus
  /-- The site hosts a priority natural habitat type or priority species (asterisk in
      Annexes I and II) affected by the plan or project. -/
  hostsPriority : Bool
  /-- Art. 6(3), Knocknamona, paras 72-75: at the time of the assessment the competent
      authorities had already adopted specific conservation objectives for this site. -/
  objectivesAdopted : Bool
  deriving DecidableEq, Repr

/-! ## Art. 6(3): screening and appropriate assessment -/

/-- The facts of a plan or project relevant to Art. 6(3). -/
structure Project where
  name : String
  /-- Directly connected with or necessary to the management of the site. -/
  managementOfSite : Bool
  /-- A significant effect on the site, individually or in combination with other plans or
      projects, can be excluded on the basis of objective information (Waddenzee). -/
  significantEffectExcluded : Bool
  /-- That exclusion relies on mitigation measures (not allowed at screening: People Over
      Wind). -/
  exclusionReliesOnMitigation : Bool
  /-- After the appropriate assessment, reasonable scientific doubt remains as to the absence
      of adverse effects on the integrity of the site (Waddenzee). -/
  scientificDoubtRemains : Bool
  /-- The conclusion of no adverse effect relies on compensatory measures (Briels). -/
  integrityReliesOnCompensation : Bool
  /-- Art. 6(3), Knocknamona, paras 80-84: the exclusion recorded above rests on an
      objective delimitation of the geographical area of influence, ruling out *any*
      risk to this site irrespective of its objectives (including plausible impact
      pathways). Distance alone has no prescribed cutoff. -/
  exclusionIsGeographical : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(3), Waddenzee and People Over Wind: the recorded screening findings leave a
    risk of significant effects, disregarding mitigation. Whether an exclusion can be used
    for this site is checked by `screenedOut`. -/
def likelySignificantEffect (p : Project) : Bool :=
  !p.significantEffectExcluded || p.exclusionReliesOnMitigation

/-- Art. 6(3), Waddenzee and Knocknamona, paras 79-84: the site can be screened out without
    mitigation. Without previously adopted objectives only a geographical exclusion can
    establish this, not a finding of low significance within the area of influence. -/
def screenedOut (s : Site) (p : Project) : Bool :=
  !likelySignificantEffect p && (p.exclusionIsGeographical || s.objectivesAdopted)

/-- Art. 6(3) first sentence: the authority cannot dispense with assessment on this record.
    If site objectives are missing and there is no geographical exclusion, a lawful
    site-specific determination must await their adoption (see `route`). -/
def assessmentRequired (s : Site) (p : Project) : Bool :=
  s.status.art6_3Applies && !p.managementOfSite && !screenedOut s p

/-- Art. 6(3): the scientific conclusion recorded for the project leaves no reasonable
    doubt (Waddenzee) and does not rely on compensation (Briels). The separate
    `art6_3Permits` decision checks the prior site-objectives requirement. -/
def integrityAscertained (p : Project) : Bool :=
  !p.scientificDoubtRemains && !p.integrityReliesOnCompensation

/-- Art. 6(3) second sentence: the authorities may agree under Art. 6(3) (either no assessment
    is required, or the assessment ascertained that integrity is not affected). -/
def art6_3Permits (s : Site) (p : Project) : Bool :=
  !assessmentRequired s p || (s.objectivesAdopted && integrityAscertained p)

/-! ## Art. 6(4): derogation -/

/-- Reasons that may be invoked under Art. 6(4). -/
inductive Reason where
  /-- Human health. -/
  | humanHealth
  /-- Public safety. -/
  | publicSafety
  /-- Beneficial consequences of primary importance for the environment. -/
  | environmentPrimary
  /-- Other imperative reasons of overriding public interest, including social or economic. -/
  | otherIROPI
  deriving DecidableEq, Repr

/-- Art. 6(4) second subparagraph: the reasons that may be raised for a priority site without
    an opinion of the Commission. -/
def Reason.priorityGround : Reason → Bool
  | .humanHealth | .publicSafety | .environmentPrimary => true
  | .otherIROPI => false

/-- Whether a reason is admissible for the site, given whether a Commission opinion was
    obtained. For non-priority sites every IROPI (including social or economic) is admissible;
    for priority sites only the listed grounds, or other IROPI after a Commission opinion.
    (The opinion is a procedural requirement; it is not binding.) -/
def Reason.admissible (s : Site) (commissionOpinion : Bool) (r : Reason) : Bool :=
  !s.hostsPriority || r.priorityGround || commissionOpinion

/-- The reasons a renewable energy project may rely on under the RED III presumption
    (Art. 16f of Directive 2018/2001): overriding public interest and public health and
    safety. -/
def Reason.ofRenewablePresumption : List Reason := [.publicSafety, .humanHealth, .otherIROPI]

/-- The facts of an Art. 6(4) derogation. -/
structure Derogation where
  /-- No alternative solutions exist. -/
  noAlternative : Bool
  /-- The reasons established as imperative and overriding (empty if none). -/
  reasons : List Reason
  /-- An opinion of the Commission was obtained. -/
  commissionOpinion : Bool
  /-- All compensatory measures necessary to protect the overall coherence of Natura 2000 are
      taken. -/
  compensatoryMeasures : Bool
  /-- Art. 6(4), Commission v Italy, paras 83-84: before consent, an Art. 6(3)
      assessment identified the adverse implications for the site's conservation objectives
      sufficiently precisely to weigh alternatives and reasons, and determine compensation. -/
  damageIdentifiedByAssessment : Bool
  deriving DecidableEq, Repr

/-- Art. 6(4): all conditions met. -/
def art6_4Permits (s : Site) (d : Derogation) : Bool :=
  s.status.art6_3Applies && s.objectivesAdopted && d.damageIdentifiedByAssessment &&
    d.noAlternative && d.compensatoryMeasures &&
    d.reasons.any (Reason.admissible s d.commissionOpinion)

/-- Art. 6(4) first subparagraph, last sentence: after an authorisation under Art. 6(4), the
    Member State informs the Commission of the compensatory measures. -/
def informCommission (s : Site) (p : Project) (d : Derogation) : Bool :=
  !art6_3Permits s p && art6_4Permits s d

/-! ## Outcome -/

/-- The legal route by which a plan or project may be agreed. -/
inductive Route where
  /-- No Art. 6(3) regime (not an SCI, SAC or SPA; Art. 6(2) or national protection may apply). -/
  | outsideArt6_3
  /-- Management of the site: Art. 6(3) does not apply. -/
  | management
  /-- Screened out: no likely significant effect. -/
  | screenedOut
  /-- Art. 6(3), Knocknamona, paras 75 and 80-84: the site is still under consideration
      and lacks previously adopted site-specific objectives. The authority must await
      those objectives to complete screening or any required appropriate assessment. -/
  | awaitingSiteObjectives
  /-- Appropriate assessment ascertained no adverse effect on integrity. -/
  | integrityAscertained
  /-- Derogation under Art. 6(4). -/
  | derogation
  /-- May not be agreed. -/
  | refused
  deriving DecidableEq, Repr

/-- The route for a plan or project, given the derogation facts. -/
def route (s : Site) (p : Project) (d : Derogation) : Route :=
  if !s.status.art6_3Applies then .outsideArt6_3
  else if p.managementOfSite then .management
  else if screenedOut s p then .screenedOut
  else if !s.objectivesAdopted then .awaitingSiteObjectives
  else if integrityAscertained p then .integrityAscertained
  else if art6_4Permits s d then .derogation
  else .refused

/-- Whether the plan or project may be agreed under Art. 6(3) or (4) (outside Art. 6(3), the
    Directive does not bar it). -/
def authorised (s : Site) (p : Project) (d : Derogation) : Bool :=
  art6_3Permits s p || art6_4Permits s d

/-! ## Theorems -/

/-- A plan or project with a likely significant effect on an SCI, SAC or SPA, not connected with
    its management, needs an appropriate assessment. -/
theorem assessment_of_likely_effect (s : Site) (p : Project)
    (hs : s.status.art6_3Applies = true) (hm : p.managementOfSite = false)
    (he : likelySignificantEffect p = true) : assessmentRequired s p = true := by
  simp [assessmentRequired, screenedOut, hs, hm, he]

/-- People Over Wind: an exclusion relying on mitigation measures does not avoid the
    appropriate assessment. -/
theorem mitigation_not_at_screening (s : Site) (p : Project)
    (hs : s.status.art6_3Applies = true) (hm : p.managementOfSite = false)
    (hmit : p.exclusionReliesOnMitigation = true) : assessmentRequired s p = true := by
  simp [assessmentRequired, screenedOut, likelySignificantEffect, hs, hm, hmit]

/-- Waddenzee: if reasonable scientific doubt remains after the appropriate assessment, the
    plan or project cannot be agreed under Art. 6(3). -/
theorem doubt_blocks_art6_3 (s : Site) (p : Project) (hr : assessmentRequired s p = true)
    (hd : p.scientificDoubtRemains = true) : art6_3Permits s p = false := by
  simp [art6_3Permits, integrityAscertained, hr, hd]

/-- Main theorem: a plan or project with a likely significant effect and an adverse effect on
    the integrity of the site (reasonable scientific doubt remains) can only be authorised via
    Art. 6(4). -/
theorem adverse_only_via_art6_4 (s : Site) (p : Project) (d : Derogation)
    (hs : s.status.art6_3Applies = true) (hm : p.managementOfSite = false)
    (he : likelySignificantEffect p = true) (hd : p.scientificDoubtRemains = true)
    (ha : authorised s p d = true) : art6_4Permits s d = true := by
  have h3 := doubt_blocks_art6_3 s p (assessment_of_likely_effect s p hs hm he) hd
  simpa [authorised, h3] using ha

/-- Briels: relying on compensatory measures to conclude no adverse effect also sends the
    project to Art. 6(4). -/
theorem compensation_only_via_art6_4 (s : Site) (p : Project) (d : Derogation)
    (hr : assessmentRequired s p = true) (hc : p.integrityReliesOnCompensation = true)
    (ha : authorised s p d = true) : art6_4Permits s d = true := by
  have : art6_3Permits s p = false := by simp [art6_3Permits, integrityAscertained, hr, hc]
  simpa [authorised, this] using ha

/-- Art. 6(4) requires no alternative solutions, compensatory measures and
    an admissible imperative reason. -/
theorem art6_4_conditions (s : Site) (d : Derogation) (h : art6_4Permits s d = true) :
    d.noAlternative = true ∧ d.compensatoryMeasures = true ∧
      ∃ r ∈ d.reasons, r.admissible s d.commissionOpinion = true := by
  simp only [art6_4Permits, Bool.and_eq_true, List.any_eq_true] at h
  exact ⟨h.1.1.2, h.1.2, h.2⟩

/-- Art. 6(4) second subparagraph: at a priority site without a Commission opinion, only human
    health, public safety or primary environmental benefits can justify the derogation. -/
theorem priority_site_strict_reasons (s : Site) (d : Derogation)
    (hp : s.hostsPriority = true) (hc : d.commissionOpinion = false)
    (h : art6_4Permits s d = true) : ∃ r ∈ d.reasons, r.priorityGround = true := by
  obtain ⟨_, _, r, hr, ha⟩ := art6_4_conditions s d h
  refine ⟨r, hr, ?_⟩
  simpa [Reason.admissible, hp, hc] using ha

/-- Corollary: at a priority site, purely economic or social reasons (other IROPI) need a
    Commission opinion. -/
theorem priority_economic_needs_opinion (s : Site) (d : Derogation)
    (hp : s.hostsPriority = true) (he : d.reasons = [.otherIROPI])
    (h : art6_4Permits s d = true) : d.commissionOpinion = true := by
  cases hc : d.commissionOpinion
  · obtain ⟨r, hr, hg⟩ := priority_site_strict_reasons s d hp hc h
    rw [he] at hr; simp at hr; subst hr; simp [Reason.priorityGround] at hg
  · rfl

/-- Art. 6(4), Commission v Italy, paras 81-84: following an assessment of the damage
    against adopted objectives, non-priority sites admit other IROPI without an opinion. -/
theorem nonpriority_economic_suffices (s : Site) (d : Derogation)
    (hs : s.status.art6_3Applies = true) (hp : s.hostsPriority = false)
    (ho : s.objectivesAdopted = true) (hd : d.damageIdentifiedByAssessment = true)
    (hn : d.noAlternative = true) (hc : d.compensatoryMeasures = true)
    (he : Reason.otherIROPI ∈ d.reasons) : art6_4Permits s d = true := by
  simp only [art6_4Permits, hs, ho, hd, hn, hc, Bool.true_and, List.any_eq_true]
  exact ⟨_, he, by simp [Reason.admissible, hp]⟩

/-- Art. 4(5) and Dragaggi: Art. 6(3) and (4) do not apply to a merely proposed site. -/
theorem proposed_site_outside_art6_3 (s : Site) (p : Project) (d : Derogation)
    (h : s.status = .proposedSCI) : route s p d = .outsideArt6_3 := by
  simp [route, h, SiteStatus.art6_3Applies]

/-- Art. 7: SPAs are subject to Art. 6(3) and (4). -/
theorem spa_under_art6_3 : SiteStatus.spa.art6_3Applies = true := rfl

/-- Art. 6(3), Knocknamona, paras 79-84: without site objectives, screening can exclude
    this site only on a geographical basis independent of its objectives and mitigation. -/
theorem screening_without_objectives_iff (s : Site) (p : Project) (ho : s.objectivesAdopted = false) :
    screenedOut s p = true ↔ p.significantEffectExcluded = true ∧
      p.exclusionReliesOnMitigation = false ∧ p.exclusionIsGeographical = true := by
  simp [screenedOut, likelySignificantEffect, ho, and_assoc]

/-- Art. 6(3), Knocknamona, paras 80-84, and Art. 6(4), Commission v Italy, para 83:
    for a non-management project without a geographical exclusion, missing site-specific
    objectives preclude consent, even with a favourable study or asserted derogation. -/
theorem missing_objectives_block_consent (s : Site) (p : Project) (d : Derogation)
    (hs : s.status.art6_3Applies = true) (hm : p.managementOfSite = false)
    (ho : s.objectivesAdopted = false) (hg : p.exclusionIsGeographical = false) :
    route s p d = .awaitingSiteObjectives ∧ authorised s p d = false := by
  simp [route, authorised, art6_3Permits, art6_4Permits, assessmentRequired,
    screenedOut, hs, hm, ho, hg]

/-- Art. 6(4), Commission v Italy, paras 83-84: uncertainty about the site's integrity
    cannot establish a derogation without a prior assessment identifying the damage. -/
theorem derogation_requires_identified_damage (s : Site) (d : Derogation)
    (h : art6_4Permits s d = true) : d.damageIdentifiedByAssessment = true := by
  simp only [art6_4Permits, Bool.and_eq_true] at h
  exact h.1.1.1.2

/-- Art. 6(3) and (4): pending objectives and refusal both withhold consent on this record. -/
theorem route_blocked_iff (s : Site) (p : Project) (d : Derogation)
    (hs : s.status.art6_3Applies = true) :
    route s p d = .refused ∨ route s p d = .awaitingSiteObjectives ↔
      authorised s p d = false := by
  unfold route authorised art6_3Permits assessmentRequired
  cases hm : p.managementOfSite <;> cases hg : screenedOut s p <;>
    cases ho : s.objectivesAdopted <;> cases hi : integrityAscertained p <;>
    cases h4 : art6_4Permits s d <;> simp_all [art6_4Permits]

/-- Art. 6(3) and (4): when a decision is not awaiting site objectives, refusal is the
    only route which withholds consent. -/
theorem route_refused_iff (s : Site) (p : Project) (d : Derogation)
    (hs : s.status.art6_3Applies = true) (h : route s p d ≠ .awaitingSiteObjectives) :
    route s p d = .refused ↔ authorised s p d = false := by
  simpa [h] using route_blocked_iff s p d hs

/-- Art. 24 of 31992L0043: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art24Addressees : List String := ["Member States"]

end EuLaw.Environment.Natura2000

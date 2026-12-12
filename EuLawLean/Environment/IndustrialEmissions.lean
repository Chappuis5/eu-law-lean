import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2010/75/EU on industrial and livestock rearing emissions (IED), as amended by
  Directive (EU) 2024/1785 (IED 2.0)

Source: consolidated version 02010L0075-20240804 (CELLAR,
<http://publications.europa.eu/resource/celex/02010L0075-20240804>, ELI
<http://data.europa.eu/eli/dir/2010/75/2024-08-04>), which includes Directive (EU) 2024/1785
(OJ L, 2024/1785, 15.7.2024). The text in force on 3 August 2024 was read from the original
32010L0075. A CELLAR query on 11 December 2026 lists Directive 2024/1785 as the only act
amending the Directive. Pending proposal, not modelled: COM(2025) 986 (environmental
simplification, amending Directives 2008/98/EC, 2010/75/EU, (EU) 2015/2193 and (EU)
2024/1785), linked by CELLAR as proposing to amend the Directive. Implementing
Decision (EU) 2026/2260 of 8 October 2026 (OJ L, 2026/2260, 16.10.2026) lays down the uniform
conditions for operating rules for rearing pigs and poultry under Art. 70i(2).

## Staged application of Directive (EU) 2024/1785

Directive 2024/1785 entered into force on 4 August 2024 (its Art. 5) and had to be transposed
by 1 July 2026 (its Art. 4(1)). Its Art. 3 staggers the application:
* Art. 3(2): for installations of activities within the scope before 4 August 2024, the new
  Art. 15(3) ("strictest achievable" ELVs) applies when the permit is updated within four
  years of, or granted after, BAT conclusions published after 1 July 2026, or updated under
  Art. 21(5), and in any case by 1 September 2036 (third subparagraph); the first and second
  subparagraphs apply the same triggers to the new Art. 14(1) points (a), (b), (ba) and (d),
  Art. 15(1), the new cost derogation of Art. 15(5), Art. 15a and Art. 16(4) for installations
  in operation (or applied for) before 1 July 2026. Until then the version of 3 August 2024
  governs (`versionOn`).
* Art. 3(3) and (4): activities newly added to Annex I apply, for installations in operation
  before 1 July 2026, within four years of that date (cold rolling, textile finishing), and
  within four years of the BAT conclusions and at the latest on 1 September 2034 (batteries,
  ore extraction, and others) (`chapterIIMandatory`).
* Art. 3(5): Chapter VIa and Annex Ia (pigs and poultry in livestock units) apply 4, 5 or 6
  years after the Art. 70i(2) implementing act, by capacity (600 LSU or more, 400 LSU or
  more, other). Art. 4 of Decision 2026/2260 counts these periods from 8 October 2026, so the
  dates are 8 October 2030, 2031 and 2032. Until then Annex I point 6.6 of the 2010 version
  (40 000 poultry places, 2 000 production pig places, 750 sow places) governs
  (`livestockRegime`).
* Art. 3(6): cost derogations granted before 1 July 2026 stay valid until reassessed, at the
  latest 4 years from 1 July 2026 or at an earlier Art. 21 reconsideration.
* Arts. 79 and 79a have no special date: they apply from the transposition date of
  1 July 2026.

On 11 December 2026 an existing installation without a triggering permit update is therefore
still under the 2010 version of Art. 15(3) (ELVs not exceeding the BAT-AELs), while the 3 %
turnover floor of Art. 79(2) and the compensation right of Art. 79a already apply.

## Scope of the model

* Art. 4: permit requirement and registration (Chapter V and, after 2024/1785, Chapter VIa).
* Art. 10 and Annex I: a representative selection of activities with their capacity
  thresholds, and the phased application of new activities. Art. 20(3): a change is
  substantial if it reaches the threshold by itself.
* Art. 14(1): the minimum permit conditions as a checklist, by version.
* Art. 15(3): ELVs under point (a) not above the upper end of the BAT-AEL range (2010) or at
  the strictest achievable level within the range (2024); point (b) with the annual check of
  emissions. Art. 15(5) (Art. 15(4) in the 2010 version): cost derogation, Annex II
  disproportionality test, cap by the Annex ELVs, reassessment every four years. Art. 15(7):
  crisis derogation of 3 months, prolongable once by 3 months.
* Art. 21(3) and (5): reconsideration within four years of the BAT conclusions, and the
  triggers.
* Art. 23: inspection plan, maximum interval between site visits (1 year for the highest risk,
  3 years for the lowest), follow-up visit within 6 months, reports within 2 and 4 months.
* Chapter III: scope (Art. 28), aggregation (Art. 29), choice of Annex V Part 1 or Part 2
  (Art. 30(2), (3)), the derogations of Art. 30(5) and (6), and the Annex V tables for SO2,
  NOx and dust from solid and liquid fuels (base values and the fluidised bed and pulverised
  lignite variants).
* Chapter VIa: Annex Ia thresholds in livestock units (Art. 70a).
* Art. 79(2): maximum fines of at least 3 % of annual Union turnover for the most serious
  infringements by legal persons. Art. 79a: compensation and the start of limitation periods.
* Arts. 80 and 83: transposition and entry into force dates.

Not modelled: Chapter I definitions beyond their use, Arts. 5 to 9, 11 to 13, 14a (EMS), 15a,
16 to 19, 22 (site closure), 24 to 27e (public participation, transformation plans, emerging
techniques), Chapter III beyond the above (transitional national plans, limited life-time
derogation, desulphurisation rates, monitoring), Chapters IV to VI (waste incineration,
solvents, titanium dioxide), Chapter VIa beyond Annex Ia, Chapter VII beyond Arts. 79 to 83,
Annex V gas turbines and gaseous fuels, and the footnote values of Annex V for refinery
residues and for plants permitted before 27 November 2002.

## Assumptions

* BAT-AELs are a range `[lower, upper]` in one unit; "not exceed the BAT-AELs" means not above
  `upper`. The "strictest achievable" ELV of the 2024 Art. 15(3) is the best level the
  operator's assessment shows the installation can reach by applying BAT, clipped into the
  range (`strictestAchievable`). Stricter ELVs are always lawful (Art. 14(4)).
* Art. 3(2) of 2024/1785 is read as one switch per installation: the first triggering permit
  grant or update, or 1 September 2036. Its third subparagraph is read literally: it covers
  every installation of an activity within the scope before 4 August 2024, including one first
  permitted after 1 July 2026 under BAT conclusions published before that date. Its first and
  second subparagraphs, and Art. 3(1) for Art. 14(1) points (aa), (bb) and (h), stage some
  points slightly differently; this is not modelled point by point. Installations of
  activities newly brought into scope are under the 2024 version from 1 July 2026, once
  Chapter II applies to them (`chapterIIMandatory`).
* "Within four years of 1 July 2026" (Art. 3(3) of 2024/1785) is read as a latest date of
  mandatory application, 1 July 2030; a Member State may apply the rules earlier.
* Annex V capacity classes: 50 to 100 MW includes 100 MW and 100 to 300 MW includes 300 MW,
  since the top class is "> 300".
* Art. 23(4) fixes only the endpoints (1 year, 3 years). Installations of intermediate risk
  are given the 3-year ceiling.
* Annex Ia point 2 is applied to the poultry of the installation even if it also rears pigs;
  point 3 adds pig and poultry livestock units without the 0,93 weighting and without the
  pigs of an excluded (organic or extensive) pig rearing. Art. 3(5) of 2024/1785 is read as
  covering every pig and poultry installation, so the 2010 point 6.6 test governs until the
  Annex Ia date of its capacity class, computed on its total livestock units.
* Art. 79a applies to infringements committed on or after 1 July 2026.
-/

namespace EuLaw.Environment.IndustrialEmissions

open EuLaw.Time

/-! ## Dates -/

/-- Art. 83: the Directive was published in OJ L 334 of 17 December 2010. -/
def publication : Date := ⟨2010, 12, 17⟩

/-- Art. 83: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce publication (some .twentiethDay)

/-- Art. 83: the Directive entered into force on 6 January 2011. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2011, 1, 6⟩ := by decide

/-- Art. 80(1): transposition and application of the listed provisions by 7 January 2013. -/
def transposition2013 : Date := ⟨2013, 1, 7⟩

/-- Art. 4(1) of Directive (EU) 2024/1785 (amending Arts. 4, 14, 15, 79 and 79a among others):
    transposition by 1 July 2026. -/
def ied2Transposition : Date := ⟨2026, 7, 1⟩

/-- Art. 5 of Directive (EU) 2024/1785 (amending this Directive): published on 15 July 2024,
    in force on the twentieth day following publication. -/
def ied2EntryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce ⟨2024, 7, 15⟩ (some .twentiethDay)

/-- Art. 5 of Directive (EU) 2024/1785: in force on 4 August 2024, the date used in Art. 3. -/
theorem ied2EntryIntoForce_eq : ied2EntryIntoForce = ⟨2024, 8, 4⟩ := by decide

/-- Art. 15(3) and Art. 15(5) as applied by Art. 3(2) of Directive (EU) 2024/1785: backstop
    of 1 September 2036 for existing installations. -/
def art15Backstop : Date := ⟨2036, 9, 1⟩

/-- Whether an optional date has been reached on `d`. Helper for Art. 15 and Art. 21. -/
def reached (o : Option Date) (d : Date) : Bool :=
  match o with
  | some t => decide (t ≤ d)
  | none => false

/-! ## Versions (Art. 3 of Directive 2024/1785) -/

/-- Arts. 14 and 15: the version of the permit rules that governs an installation. -/
inductive Version where
  /-- Arts. 14 and 15 as in force on 3 August 2024. -/
  | v2010
  /-- Arts. 14 and 15 as amended by Directive (EU) 2024/1785. -/
  | v2024
  deriving DecidableEq, Repr

/-- Art. 15(3) and (5) as applied by Art. 3(2) of Directive (EU) 2024/1785: the facts that
    decide when the amended rules reach an installation. -/
structure Transition where
  /-- The installation carries out an activity within the scope of the Directive before
      4 August 2024 (Art. 3(2), third subparagraph, of Directive 2024/1785). -/
  scopeBefore2024 : Bool
  /-- The first permit grant or update that triggers the 2024 rules: a grant or an update
      within 4 years of BAT conclusions published after 1 July 2026, or an update under
      Art. 21(5). -/
  trigger : Option Date
  deriving DecidableEq, Repr

/-- Arts. 14(1), 15(3) and 15(5) with Art. 3(2) of Directive (EU) 2024/1785: the version that
    governs the installation on date `d`. -/
def versionOn (t : Transition) (d : Date) : Version :=
  if t.scopeBefore2024 then
    if art15Backstop ≤ d ∨ reached t.trigger d = true then .v2024 else .v2010
  else if ied2Transposition ≤ d then .v2024 else .v2010

/-- Art. 15(3) with Art. 3(2) of Directive (EU) 2024/1785: from 1 September 2036 every
    installation is under the amended version. -/
theorem versionOn_backstop (t : Transition) (d : Date) (h : art15Backstop ≤ d) :
    versionOn t d = .v2024 := by
  have h1 : art15Backstop.toDays ≤ d.toDays := h
  have h2 : ied2Transposition.toDays ≤ art15Backstop.toDays := by decide
  have h3 : ied2Transposition ≤ d := show ied2Transposition.toDays ≤ d.toDays by omega
  unfold versionOn
  cases t.scopeBefore2024 <;> simp [h, h3]

/-- Art. 15(3) with Art. 3(2) of Directive (EU) 2024/1785: an installation whose permit has
    not been updated is still under the 2010 version on 11 December 2026. -/
theorem existing_untriggered_2026 :
    versionOn ⟨true, none⟩ ⟨2026, 12, 11⟩ = .v2010 := by decide

/-! ## Art. 4: obligation to hold a permit -/

/-- Art. 4(1): the Chapters of the Directive that cover an installation. -/
structure Chapters where
  /-- Chapter II (Annex I activities). -/
  chII : Bool
  /-- Chapter III (large combustion plants). -/
  chIII : Bool
  /-- Chapter IV (waste incineration). -/
  chIV : Bool
  /-- Chapter V (solvents). -/
  chV : Bool
  /-- Chapter VI (titanium dioxide). -/
  chVI : Bool
  /-- Chapter VIa (livestock, Annex Ia). -/
  chVIa : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1) second subparagraph: Member States may provide for registration of
    installations covered only by Chapter V or, from 1 July 2026, only by Chapter V or
    Chapter VIa. -/
def registrationEligible (d : Date) (c : Chapters) : Bool :=
  let onlyV := c.chV && !c.chII && !c.chIII && !c.chIV && !c.chVI && !c.chVIa
  let onlyVIa := c.chVIa && !c.chII && !c.chIII && !c.chIV && !c.chV && !c.chVI
  onlyV || (decide (ied2Transposition ≤ d) && onlyVIa)

/-- Art. 4(1): an installation is operated lawfully only with a permit or, where the Member
    State has set up a registration procedure in a binding act (third subparagraph) and the
    installation is eligible, after registration (at least a notification). -/
def operationLawful (d : Date) (c : Chapters) (permit msRegistrationScheme registered : Bool) :
    Bool :=
  permit || (registrationEligible d c && msRegistrationScheme && registered)

/-- Art. 4(1): an installation under Chapter II needs a permit; registration is not open. -/
theorem chII_needs_permit (d : Date) (c : Chapters) (s r : Bool) (h : c.chII = true)
    (hl : operationLawful d c false s r = true) : False := by
  simp [operationLawful, registrationEligible, h] at hl

/-! ## Art. 10 and Annex I: activities and capacity thresholds -/

/-- Art. 10 and Annex I: a representative selection of activities with their capacities. -/
inductive AnnexIActivity where
  /-- Point 1.1: combustion of fuels, total rated thermal input in MW (50 MW or more). -/
  | combustion (mw : Nat)
  /-- Point 2.2: pig iron or steel, capacity in kg per hour (exceeding 2,5 t per hour). -/
  | steel (kgPerHour : Nat)
  /-- Point 2.3(a): hot-rolling mills, t of crude steel per hour (exceeding 20). -/
  | hotRolling (tPerHour : Nat)
  /-- Point 2.3(aa), inserted by 2024/1785: cold-rolling mills, t per hour (exceeding 10). -/
  | coldRolling (tPerHour : Nat)
  /-- Point 2.7, inserted by 2024/1785: battery manufacture, t of cells per year
      (15 000 or more). -/
  | batteries (tPerYear : Nat)
  /-- Point 3.1(a): cement clinker in rotary kilns, t per day (exceeding 500). -/
  | cementRotary (tPerDay : Nat)
  /-- Point 3.1(a): cement clinker in other kilns, t per day (exceeding 50). -/
  | cementOtherKiln (tPerDay : Nat)
  /-- Point 3.3: glass, melting capacity in t per day (exceeding 20). -/
  | glass (tPerDay : Nat)
  /-- Point 3.5: ceramics, t per day (exceeding 75), or kiln capacity in litres (exceeding
      4 m3) with setting density in kg/m3 (exceeding 300). -/
  | ceramics (tPerDay kilnLitres densityKgM3 : Nat)
  /-- Point 3.6, inserted by 2024/1785: extraction of a listed ore on an industrial scale. -/
  | oreExtraction (listedOre industrialScale : Bool)
  /-- Point 5.1: disposal or recovery of hazardous waste, t per day (exceeding 10). -/
  | hazardousWaste (tPerDay : Nat)
  /-- Point 5.4: landfills receiving more than 10 t per day or with a total capacity exceeding
      25 000 t, excluding landfills of inert waste. -/
  | landfill (tPerDay totalTonnes : Nat) (inert : Bool)
  /-- Point 6.1(b): paper or cardboard, t per day (exceeding 20). -/
  | paper (tPerDay : Nat)
  /-- Point 6.2: pre-treatment or dyeing of textiles, t per day (exceeding 10). -/
  | textilePretreatment (tPerDay : Nat)
  /-- Point 6.2 as amended by 2024/1785: finishing of textiles, t per day (exceeding 10). -/
  | textileFinishing (tPerDay : Nat)
  /-- Point 6.4(a): slaughterhouses, carcass t per day (greater than 50). -/
  | slaughterhouse (tPerDay : Nat)
  /-- Point 6.4(c): treatment of milk only, t received per day (greater than 200). -/
  | milk (tPerDay : Nat)
  deriving DecidableEq, Repr

/-- Annex I: whether the capacity threshold of the point is reached. "Exceeding" and "greater
    than" are strict, "or more" is not. -/
def AnnexIActivity.meetsThreshold : AnnexIActivity → Bool
  | .combustion mw => decide (50 ≤ mw)
  | .steel kg => decide (2500 < kg)
  | .hotRolling t => decide (20 < t)
  | .coldRolling t => decide (10 < t)
  | .batteries t => decide (15000 ≤ t)
  | .cementRotary t => decide (500 < t)
  | .cementOtherKiln t => decide (50 < t)
  | .glass t => decide (20 < t)
  | .ceramics t litres density => decide (75 < t) || (decide (4000 < litres) && decide (300 < density))
  | .oreExtraction listed industrial => listed && industrial
  | .hazardousWaste t => decide (10 < t)
  | .landfill t total inert => !inert && (decide (10 < t) || decide (25000 < total))
  | .paper t => decide (20 < t)
  | .textilePretreatment t => decide (10 < t)
  | .textileFinishing t => decide (10 < t)
  | .slaughterhouse t => decide (50 < t)
  | .milk t => decide (200 < t)

/-- Art. 3(3) and (4) of Directive (EU) 2024/1785 for Annex I: when an activity is covered. -/
inductive Phase where
  /-- In Annex I before 4 August 2024. -/
  | longStanding
  /-- Art. 3(3) of 2024/1785: within four years of 1 July 2026. -/
  | by2030
  /-- Art. 3(4) of 2024/1785: within 4 years of the BAT conclusions, at the latest on
      1 September 2034. -/
  | batOr2034
  deriving DecidableEq, Repr

/-- Annex I with Art. 3(3) and (4) of Directive (EU) 2024/1785: the phase of each point. -/
def AnnexIActivity.phase : AnnexIActivity → Phase
  | .coldRolling _ | .textileFinishing _ => .by2030
  | .batteries _ | .oreExtraction _ _ => .batOr2034
  | _ => .longStanding

/-- Annex I with Art. 3(3) of Directive (EU) 2024/1785: four years from 1 July 2026. -/
def newActivities2030 : Date := ied2Transposition.addMonths 48

/-- Annex I with Art. 3(3) of Directive (EU) 2024/1785: 1 July 2030. -/
theorem newActivities2030_eq : newActivities2030 = ⟨2030, 7, 1⟩ := by decide

/-- Annex I with Art. 3(4) of Directive (EU) 2024/1785: backstop of 1 September 2034. -/
def newActivitiesBackstop : Date := ⟨2034, 9, 1⟩

/-- Annex I with Art. 3(4) of Directive (EU) 2024/1785: 4 years from the publication of the
    BAT conclusions for the main activity, or 1 September 2034, whichever is earlier. -/
def batOrBackstop : Option Date → Date
  | some p => if p.addMonths 48 ≤ newActivitiesBackstop then p.addMonths 48 else newActivitiesBackstop
  | none => newActivitiesBackstop

/-- Art. 10 and Annex I with Art. 3(3) and (4) of Directive (EU) 2024/1785: Chapter II applies
    mandatorily to the activity on date `d` (BAT conclusions published on `batPub`). The
    deferral of Art. 3(3) covers only installations in operation before 1 July 2026; others
    are covered from that date. -/
def chapterIIMandatory (a : AnnexIActivity) (d : Date) (batPub : Option Date)
    (inOperationBefore2026 : Bool) : Bool :=
  a.meetsThreshold &&
    match a.phase with
    | .longStanding => true
    | .by2030 =>
      if inOperationBefore2026 then decide (newActivities2030 ≤ d)
      else decide (ied2Transposition ≤ d)
    | .batOr2034 => decide (batOrBackstop batPub ≤ d)

/-- Annex I with Art. 3(4) of Directive (EU) 2024/1785: the latest date is never after
    1 September 2034. -/
theorem batOrBackstop_le (p : Option Date) : batOrBackstop p ≤ newActivitiesBackstop := by
  show (batOrBackstop p).toDays ≤ newActivitiesBackstop.toDays
  cases p with
  | none => exact Nat.le_refl _
  | some q =>
    by_cases hc : q.addMonths 48 ≤ newActivitiesBackstop
    · simp only [batOrBackstop, hc, ↓reduceIte]; exact hc
    · simp only [batOrBackstop, hc, ↓reduceIte]; exact Nat.le_refl _

/-- Art. 20(3): a change or extension is substantial if it reaches by itself the capacity
    threshold of Annex I. -/
def substantialChange (change : AnnexIActivity) : Bool := change.meetsThreshold

/-! ## Art. 14(1): permit conditions -/

/-- Art. 14(1) second subparagraph: the minimum measures in a permit. -/
inductive Art14Point where
  /-- Point (a): emission limit values. -/
  | a
  /-- Point (aa), inserted by 2024/1785: environmental performance limit values. -/
  | aa
  /-- Point (ab), inserted by 2024/1785: substances of very high concern and restrictions. -/
  | ab
  /-- Point (b): soil, groundwater and waste. -/
  | b
  /-- Point (ba), inserted by 2024/1785: environmental management system (Art. 14a). -/
  | ba
  /-- Point (bb), inserted by 2024/1785: monitoring of resource consumption and reuse. -/
  | bb
  /-- Point (c): emission monitoring. -/
  | c
  /-- Point (d): at least annual reporting to the competent authority. -/
  | d
  /-- Point (e): maintenance and periodic monitoring of soil and groundwater. -/
  | e
  /-- Point (f): conditions other than normal operating conditions. -/
  | f
  /-- Point (g): long-distance or transboundary pollution. -/
  | g
  /-- Point (h): conditions for assessing compliance. -/
  | h
  deriving DecidableEq, Repr

/-- Art. 14(1): the points required in each version. -/
def requiredPoints : Version → List Art14Point
  | .v2010 => [.a, .b, .c, .d, .e, .f, .g, .h]
  | .v2024 => [.a, .aa, .ab, .b, .ba, .bb, .c, .d, .e, .f, .g, .h]

/-- Art. 14(1): the permit includes every required measure. -/
def permitConditionsComplete (v : Version) (included : List Art14Point) : Bool :=
  (requiredPoints v).all (fun p => included.contains p)

/-- Art. 14(1): a permit complete under the amended version is complete under the 2010
    version. -/
theorem complete_2024_2010 (l : List Art14Point)
    (h : permitConditionsComplete .v2024 l = true) : permitConditionsComplete .v2010 l = true := by
  simp_all [permitConditionsComplete, requiredPoints]

/-! ## Art. 15: emission limit values and derogations -/

/-- Art. 3(13) and Art. 15(3): a BAT-AEL range of BAT conclusions, in one unit (for example
    mg/Nm3). -/
structure BatAel where
  /-- Strictest end of the range. -/
  lower : Nat
  /-- Least strict end of the range. -/
  upper : Nat
  deriving DecidableEq, Repr

/-- Art. 15(3) as amended by 2024/1785: the strictest achievable ELV, the best level the
    installation can reach by applying BAT (operator's assessment of the entire range),
    within the BAT-AEL range. -/
def strictestAchievable (r : BatAel) (achievable : Nat) : Nat :=
  min r.upper (max r.lower achievable)

/-- Art. 15(3)(a): the highest lawful ELV: the upper BAT-AEL (2010 version) or the strictest
    achievable level (2024 version). -/
def elvCeiling : Version → BatAel → Nat → Nat
  | .v2010, r, _ => r.upper
  | .v2024, r, a => strictestAchievable r a

/-- Art. 15(5) (Art. 15(4) in the 2010 version): the grounds of a cost derogation. -/
inductive DerogationGround where
  /-- Point (a): geographical location or local environmental conditions. -/
  | location
  /-- Point (b): technical characteristics of the installation. -/
  | technical
  deriving DecidableEq, Repr

/-- Art. 15(5) and Annex II (Art. 15(4) in the 2010 version): a derogation for disproportionate
    costs. -/
structure CostDerogation where
  /-- The ground shown by the assessment, if any. -/
  ground : Option DerogationGround
  /-- Annex II point 1: net costs of complying with the BAT-AELs, in cents. -/
  costsCents : Nat
  /-- Annex II point 2: monetised environmental benefits, in cents. -/
  benefitsCents : Nat
  /-- Annex II point 3.2(b): margin by which costs must exceed benefits, in basis points. -/
  marginBp : Nat
  /-- Second subparagraph: reasons and assessment documented in an annex to the permit. -/
  documented : Bool
  /-- Fourth subparagraph (2010: fourth subparagraph of Art. 15(4)): no significant
      pollution, high level of protection. -/
  noSignificantPollution : Bool
  /-- Fourth subparagraph (2024 only): compliance with environmental quality standards
      (Art. 18) put at risk. -/
  eqsAtRisk : Bool
  /-- Fourth subparagraph (2024 only): the operator assessed the impact on the receiving
      environment. -/
  impactAssessed : Bool
  /-- Date of grant. -/
  grantedOn : Date
  deriving DecidableEq, Repr

/-- Art. 15(5) and Annex II point 3: costs disproportionately higher than benefits. -/
def CostDerogation.disproportionate (dg : CostDerogation) : Bool :=
  decide (dg.benefitsCents * (10000 + dg.marginBp) < dg.costsCents * 10000)

/-- Art. 15(4) of the 2010 version: the conditions of a cost derogation. -/
def CostDerogation.baseValid (dg : CostDerogation) : Bool :=
  dg.ground.isSome && dg.disproportionate && dg.documented && dg.noSignificantPollution

/-- Art. 15(5) (2024) and Art. 15(4) (2010): a valid cost derogation. The 2024 version adds the
    impact assessment and the bar where environmental quality standards are at risk. -/
def derogationValid : Version → CostDerogation → Bool
  | .v2010, dg => dg.baseValid
  | .v2024, dg => dg.baseValid && !dg.eqsAtRisk && dg.impactAssessed

/-- Art. 15(5): a derogation valid under the amended version was valid under the 2010
    version. -/
theorem derogationValid_2024_2010 (dg : CostDerogation)
    (h : derogationValid .v2024 dg = true) : derogationValid .v2010 dg = true := by
  simp only [derogationValid, Bool.and_eq_true] at h ⊢
  exact h.1.1

/-- Art. 15(7), inserted by 2024/1785: crisis derogation of at most three months, prolonged at
    most once by three months while the reasons persist. -/
def crisisLawful (months prolongMonths : Nat) (reasonsPersist : Bool) : Bool :=
  decide (months ≤ 3) && decide (prolongMonths ≤ 3) && (prolongMonths == 0 || reasonsPersist)

/-- Art. 15(7): a crisis derogation lasts at most six months in total. -/
theorem crisis_le_six (m p : Nat) (r : Bool) (h : crisisLawful m p r = true) : m + p ≤ 6 := by
  simp only [crisisLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 15(3), (5) and (7): the basis on which an ELV was set. -/
inductive Basis where
  /-- Art. 15(3)(a): same or shorter periods and the same reference conditions as the
      BAT-AELs. -/
  | routeA
  /-- Art. 15(3)(b): different values, periods or reference conditions, with an annual check
      of emissions. -/
  | routeB
  /-- Art. 15(5) (2010: Art. 15(4)): cost derogation. -/
  | costDerogation (dg : CostDerogation)
  /-- Art. 15(7) (2024 only): crisis derogation. -/
  | crisis (months prolongMonths : Nat) (reasonsPersist : Bool)
  deriving DecidableEq, Repr

/-- Art. 15(5) third subparagraph and Art. 30: an ELV set out in an Annex (for example
    Annex V) caps the permit ELV. -/
def annexOk (annexElv : Option Nat) (elv : Nat) : Bool :=
  match annexElv with
  | some a => decide (elv ≤ a)
  | none => true

/-- Art. 15(3), (5) and (7): the ELV `elv` is lawful for BAT-AEL range `r`, achievable level
    `achievable` and Annex ELV `annexElv`. -/
def elvLawful (v : Version) (r : BatAel) (achievable : Nat) (annexElv : Option Nat) :
    Basis → Nat → Bool
  | .routeA, elv => decide (elv ≤ elvCeiling v r achievable) && annexOk annexElv elv
  | .routeB, elv => annexOk annexElv elv
  | .costDerogation dg, elv => derogationValid v dg && annexOk annexElv elv
  | .crisis m p persist, _ => v == .v2024 && crisisLawful m p persist

/-- Art. 15(3)(b): emissions under normal operating conditions, assessed at least annually,
    have not exceeded the upper BAT-AEL. -/
def routeBEmissionsOk (r : BatAel) (validatedAverages : List Nat) : Bool :=
  validatedAverages.all (fun e => decide (e ≤ r.upper))

/-- Art. 15(3)(a): absent a derogation, an ELV never exceeds the upper end of the BAT-AEL
    range, in both versions. -/
theorem elv_le_batAel (v : Version) (r : BatAel) (a : Nat) (ann : Option Nat) (elv : Nat)
    (h : elvLawful v r a ann .routeA elv = true) : elv ≤ r.upper := by
  simp only [elvLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨h1, _⟩ := h
  cases v <;> simp only [elvCeiling, strictestAchievable] at h1 <;> omega

/-- Art. 15(3) as amended: the ELV is at most the strictest achievable level. -/
theorem elv_le_achievable (r : BatAel) (a : Nat) (ann : Option Nat) (elv : Nat)
    (h : elvLawful .v2024 r a ann .routeA elv = true) (hr : r.lower ≤ a) : elv ≤ a := by
  simp only [elvLawful, Bool.and_eq_true, elvCeiling, strictestAchievable] at h
  have h1 := of_decide_eq_true h.1
  omega

/-- Art. 15(3): an ELV lawful under the amended version is lawful under the 2010 version. -/
theorem routeA_2024_2010 (r : BatAel) (a : Nat) (ann : Option Nat) (elv : Nat)
    (h : elvLawful .v2024 r a ann .routeA elv = true) :
    elvLawful .v2010 r a ann .routeA elv = true := by
  simp only [elvLawful, Bool.and_eq_true, elvCeiling, strictestAchievable] at h ⊢
  have h1 := of_decide_eq_true h.1
  exact ⟨decide_eq_true (by omega), h.2⟩

/-- Art. 15(5) third subparagraph: even with a cost derogation, the ELV does not exceed the
    ELV of the Annexes. -/
theorem derogation_le_annex (v : Version) (r : BatAel) (a cap : Nat) (dg : CostDerogation)
    (elv : Nat) (h : elvLawful v r a (some cap) (.costDerogation dg) elv = true) : elv ≤ cap := by
  simp only [elvLawful, annexOk, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 15(3)(b), counterexample: point (b) allows a permit value above the upper BAT-AEL, so
    the bound holds for point (a) only; compliance is then checked on emissions. -/
theorem routeB_above_batAel :
    elvLawful .v2010 ⟨10, 20⟩ 10 none .routeB 30 = true ∧ ¬ (30 ≤ (20 : Nat)) := by decide

/-- Art. 15(3), counterexample: an ELV at the upper BAT-AEL was lawful under the 2010 version
    but is not under the amended version when the installation can achieve less. -/
theorem upper_not_strictest :
    elvLawful .v2010 ⟨10, 20⟩ 12 none .routeA 20 = true ∧
      elvLawful .v2024 ⟨10, 20⟩ 12 none .routeA 20 = false := by decide

/-- Art. 15(3), non-vacuity witness for `elv_le_batAel`: a lawful ELV exists in each version. -/
theorem elvLawful_witness (v : Version) : elvLawful v ⟨10, 20⟩ 12 (some 30) .routeA 12 = true := by
  cases v <;> decide

/-- Art. 15(5) fifth subparagraph (2024): reassessment every four years, or at an earlier
    reconsideration under Art. 21. -/
def reassessmentDue (grantedOn : Date) (reconsideration : Option Date) : Date :=
  match reconsideration with
  | some r => if r ≤ grantedOn.addMonths 48 then r else grantedOn.addMonths 48
  | none => grantedOn.addMonths 48

/-- Art. 15(5) fifth subparagraph: the reassessment is never later than four years after the
    grant. -/
theorem reassessmentDue_le (g : Date) (r : Option Date) :
    reassessmentDue g r ≤ g.addMonths 48 := by
  show (reassessmentDue g r).toDays ≤ (g.addMonths 48).toDays
  cases r with
  | none => exact Nat.le_refl _
  | some x =>
    by_cases hc : x ≤ g.addMonths 48
    · simp only [reassessmentDue, hc, ↓reduceIte]; exact hc
    · simp only [reassessmentDue, hc, ↓reduceIte]; exact Nat.le_refl _

/-- Art. 15(5) with Art. 3(6) of Directive (EU) 2024/1785: a derogation granted before
    1 July 2026 is reassessed 4 years from 1 July 2026 or at an earlier reconsideration. -/
def legacyReassessmentDue (reconsideration : Option Date) : Date :=
  reassessmentDue ied2Transposition reconsideration

/-- Art. 15(5) with Art. 3(6) of Directive (EU) 2024/1785: at the latest 1 July 2030. -/
theorem legacyReassessmentDue_le (r : Option Date) :
    legacyReassessmentDue r ≤ ⟨2030, 7, 1⟩ := by
  have h := reassessmentDue_le ied2Transposition r
  have e : ied2Transposition.addMonths 48 = ⟨2030, 7, 1⟩ := by decide
  rw [e] at h
  exact h

/-! ## Art. 21: reconsideration of permit conditions -/

/-- Art. 21(3): within 4 years of publication of BAT conclusions on the main activity, the
    permit conditions are reconsidered and, if necessary, updated, and the installation
    complies with them. -/
def reconsiderationDeadline (batPub : Date) : Date := batPub.addMonths 48

/-- Art. 21(3): the deadline falls in the same month four years later, on the same day or (for
    29 February) the last day of the month. -/
theorem reconsideration_within_four_years (pub : Date) (h : pub.Valid) :
    (reconsiderationDeadline pub).year = pub.year + 4 ∧
      (reconsiderationDeadline pub).month = pub.month ∧
      (reconsiderationDeadline pub).day ≤ pub.day := by
  unfold Date.Valid at h
  obtain ⟨_, h1, h2, _, _⟩ := h
  simp only [reconsiderationDeadline, Date.addMonths]
  exact ⟨by omega, by omega, Nat.min_le_left _ _⟩

/-- Art. 21(3): reconsideration and compliance are on time. -/
def reconsideredOnTime (batPub reconsideredOn : Date) : Bool :=
  decide (batPub ≤ reconsideredOn) && decide (reconsideredOn ≤ reconsiderationDeadline batPub)

/-- Art. 21(5): cases in which permit conditions are reconsidered in any event. -/
inductive Art21Trigger where
  /-- Point (a): pollution requires revised or new ELVs. -/
  | significantPollution
  /-- Point (b): operational safety requires other techniques. -/
  | operationalSafety
  /-- Point (c): compliance with an environmental quality standard (Art. 18). -/
  | qualityStandard
  /-- Point (d), inserted by 2024/1785: request to extend the operation of a landfill
      (Annex I point 5.4). -/
  | landfillExtension
  deriving DecidableEq, Repr

/-- Art. 21(5): whether the trigger exists in the version. -/
def triggerApplies : Version → Art21Trigger → Bool
  | .v2010, .landfillExtension => false
  | _, _ => true

/-- Art. 21(4) and (5): reconsideration required outside the four-year cycle. -/
def mustReconsider (v : Version) (triggers : List Art21Trigger)
    (noBatConclusions significantReductionPossible : Bool) : Bool :=
  triggers.any (triggerApplies v) || (noBatConclusions && significantReductionPossible)

/-! ## Art. 23: environmental inspections -/

/-- Art. 23(4): risk class from the systematic appraisal of environmental risks. -/
inductive Risk where
  /-- Installations posing the highest risks. -/
  | highest
  /-- Installations between the two ends. -/
  | intermediate
  /-- Installations posing the lowest risks. -/
  | lowest
  deriving DecidableEq, Repr

/-- Art. 23(4) second subparagraph: the maximum period between two site visits, in months
    (1 year for the highest risks, 3 years for the lowest; intermediate risks: 3 years, see
    Assumptions). -/
def maxIntervalMonths : Risk → Nat
  | .highest => 12
  | .intermediate => 36
  | .lowest => 36

/-- Art. 23(4): the interval chosen by the inspection programme is lawful. -/
def intervalLawful (r : Risk) (months : Nat) : Bool := decide (months ≤ maxIntervalMonths r)

/-- Art. 23(4): the maximum interval is between one and three years. -/
theorem maxInterval_between (r : Risk) : 12 ≤ maxIntervalMonths r ∧ maxIntervalMonths r ≤ 36 := by
  cases r <;> decide

/-- Art. 23(4): a lawful interval never exceeds three years, and one year for the highest
    risks. -/
theorem intervalLawful_bound (r : Risk) (m : Nat) (h : intervalLawful r m = true) :
    m ≤ 36 ∧ (r = .highest → m ≤ 12) := by
  simp only [intervalLawful, decide_eq_true_eq] at h
  cases r <;> simp only [maxIntervalMonths] at h
  · exact ⟨by omega, fun _ => h⟩
  · exact ⟨h, fun e => by cases e⟩
  · exact ⟨h, fun e => by cases e⟩

/-- Art. 23(4) second and third subparagraphs: the latest date of the next site visit; after an
    important case of non-compliance, within 6 months. -/
def nextVisitDeadline (lastVisit : Date) (r : Risk) (importantNonCompliance : Bool) : Date :=
  lastVisit.addMonths (if importantNonCompliance then 6 else maxIntervalMonths r)

/-- Art. 23(6) second subparagraph: the report is notified to the operator within 2 months of
    the site visit. -/
def reportNotificationDeadline (visit : Date) : Date := visit.addMonths 2

/-- Art. 23(6) second subparagraph: the report is made public within 4 months of the site
    visit. -/
def reportPublicationDeadline (visit : Date) : Date := visit.addMonths 4

/-- Art. 23(3): the content of an environmental inspection plan. -/
structure InspectionPlan where
  /-- Point (a): general assessment of significant environmental issues. -/
  generalAssessment : Bool
  /-- Point (b): geographical area. -/
  area : Bool
  /-- Point (c): register of the installations. -/
  register : Bool
  /-- Point (d): procedures for routine inspection programmes. -/
  routineProcedures : Bool
  /-- Point (e): procedures for non-routine inspections. -/
  nonRoutineProcedures : Bool
  /-- Point (f): cooperation between inspection authorities (only where necessary). -/
  cooperation : Bool
  deriving DecidableEq, Repr

/-- Art. 23(2) and (3): the plan covers the installation and has the required content. -/
def planComplete (p : InspectionPlan) (coversInstallation cooperationNecessary : Bool) : Bool :=
  coversInstallation && p.generalAssessment && p.area && p.register && p.routineProcedures &&
    p.nonRoutineProcedures && (!cooperationNecessary || p.cooperation)

/-- Art. 23(5): events that require a non-routine inspection as soon as possible. -/
def nonRoutineRequired (seriousComplaint seriousAccident nonCompliance : Bool) : Bool :=
  seriousComplaint || seriousAccident || nonCompliance

/-! ## Chapter III: large combustion plants -/

/-- Art. 28 second paragraph: combustion plants excluded from Chapter III. -/
inductive Art28Exclusion where
  /-- Point (a): products of combustion used for direct heating, drying or treatment of
      objects or materials. -/
  | directHeating
  /-- Point (b): post-combustion plants purifying waste gases, not operated independently. -/
  | postCombustion
  /-- Point (c): regeneration of catalytic cracking catalysts. -/
  | catalystRegeneration
  /-- Point (d): conversion of hydrogen sulphide into sulphur. -/
  | hydrogenSulphide
  /-- Point (e): reactors used in the chemical industry. -/
  | chemicalReactor
  /-- Point (f): coke battery furnaces. -/
  | cokeBattery
  /-- Point (g): cowpers. -/
  | cowper
  /-- Point (h): propulsion of a vehicle, ship or aircraft. -/
  | propulsion
  /-- Point (i): gas turbines and gas engines on offshore platforms. -/
  | offshore
  /-- Point (j): plants using solid or liquid waste as fuel other than biomass waste of
      Art. 3(31)(b). -/
  | wasteFuel
  deriving DecidableEq, Repr

/-- Art. 28: Chapter III applies to combustion plants of 50 MW or more, except the plants
    listed in points (a) to (j). -/
def chapterIIIApplies (totalMW : Nat) (exclusion : Option Art28Exclusion) : Bool :=
  decide (50 ≤ totalMW) && exclusion.isNone

/-- Art. 29(1) to (3): plants discharging through a common stack are added together; units below
    15 MW are not considered. -/
def aggregatedInput (unitsMW : List Nat) : Nat :=
  (unitsMW.filter (fun u => decide (15 ≤ u))).foldr (· + ·) 0

/-- Annex V: fuel categories of the tables for solid and liquid fuels. -/
inductive Fuel where
  /-- Coal, lignite and other solid fuels. -/
  | solid
  /-- Biomass. -/
  | biomass
  /-- Peat. -/
  | peat
  /-- Liquid fuels. -/
  | liquid
  deriving DecidableEq, Repr

/-- Annex V: capacity classes of total rated thermal input. -/
inductive CapacityClass where
  /-- 50 to 100 MW. -/
  | c50to100
  /-- 100 to 300 MW. -/
  | c100to300
  /-- More than 300 MW. -/
  | over300
  deriving DecidableEq, Repr

/-- Annex V and Art. 28: the class of a plant (none below 50 MW). -/
def capacityClass (mw : Nat) : Option CapacityClass :=
  if mw < 50 then none
  else if mw ≤ 100 then some .c50to100
  else if mw ≤ 300 then some .c100to300
  else some .over300

/-- Annex V: combustion techniques with their own values. -/
inductive Technique where
  /-- Any technique without a special value. -/
  | standard
  /-- Bubbling fluidised bed combustion. -/
  | bubblingFbc
  /-- Circulating or pressurised fluidised bed combustion. -/
  | circulatingOrPressurisedFbc
  /-- Pulverised lignite combustion. -/
  | pulverisedLignite
  deriving DecidableEq, Repr

/-- Annex V: whether the technique is fluidised bed combustion. -/
def Technique.isFbc : Technique → Bool
  | .bubblingFbc | .circulatingOrPressurisedFbc => true
  | _ => false

/-- Annex V: pollutants of the tables. -/
inductive Pollutant where
  /-- Sulphur dioxide (points 2). -/
  | so2
  /-- Nitrogen oxides (points 4). -/
  | nox
  /-- Dust (points 7). -/
  | dust
  deriving DecidableEq, Repr

/-- Art. 30(2) and (3): Part 1 (existing plants) or Part 2 (other plants) of Annex V. -/
inductive AnnexVPart where
  /-- Part 1, plants of Art. 30(2). -/
  | part1
  /-- Part 2, plants of Art. 30(3). -/
  | part2
  deriving DecidableEq, Repr

/-- Art. 30(2) and (3): Part 1 applies to plants permitted (or with a complete application)
    before 7 January 2013 and in operation by 7 January 2014, unless they had the exemption of
    Art. 4(4) of Directive 2001/80/EC; all others are under Part 2. Art. 30(7): an extension is
    under Part 2. -/
def annexVPart (permitOrApplication operation : Date) (exempt2001_80 extension : Bool) :
    AnnexVPart :=
  if permitOrApplication < transposition2013 ∧ operation ≤ (⟨2014, 1, 7⟩ : Date) ∧
      exempt2001_80 = false ∧ extension = false then .part1
  else .part2

/-- Annex V Part 1 points 2, 4 and 7 and Part 2 points 2, 4 and 7: ELVs in mg/Nm3 for
    combustion plants using solid or liquid fuels (gas turbines and gas engines excepted). -/
def annexVElv : AnnexVPart → Pollutant → Fuel → CapacityClass → Technique → Nat
  -- Part 1, point 2: SO2
  | .part1, .so2, .solid, .c50to100, _ => 400
  | .part1, .so2, .solid, .c100to300, _ => 250
  | .part1, .so2, .solid, .over300, _ => 200
  | .part1, .so2, .biomass, _, _ => 200
  | .part1, .so2, .peat, .over300, _ => 200
  | .part1, .so2, .peat, _, _ => 300
  | .part1, .so2, .liquid, .c50to100, _ => 350
  | .part1, .so2, .liquid, .c100to300, _ => 250
  | .part1, .so2, .liquid, .over300, _ => 200
  -- Part 1, point 4: NOx
  | .part1, .nox, .solid, .c50to100, t => if t == .pulverisedLignite then 450 else 300
  | .part1, .nox, .solid, _, _ => 200
  | .part1, .nox, .biomass, .c50to100, _ | .part1, .nox, .peat, .c50to100, _ => 300
  | .part1, .nox, .biomass, .c100to300, _ | .part1, .nox, .peat, .c100to300, _ => 250
  | .part1, .nox, .biomass, .over300, _ | .part1, .nox, .peat, .over300, _ => 200
  | .part1, .nox, .liquid, .c50to100, _ => 450
  | .part1, .nox, .liquid, .c100to300, _ => 200
  | .part1, .nox, .liquid, .over300, _ => 150
  -- Part 1, point 7: dust
  | .part1, .dust, _, .c50to100, _ => 30
  | .part1, .dust, .solid, .c100to300, _ | .part1, .dust, .liquid, .c100to300, _ => 25
  | .part1, .dust, _, .c100to300, _ => 20
  | .part1, .dust, _, .over300, _ => 20
  -- Part 2, point 2: SO2
  | .part2, .so2, .solid, .c50to100, _ => 400
  | .part2, .so2, .solid, .c100to300, _ => 200
  | .part2, .so2, .solid, .over300, t => if t == .circulatingOrPressurisedFbc then 200 else 150
  | .part2, .so2, .biomass, .over300, _ => 150
  | .part2, .so2, .biomass, _, _ => 200
  | .part2, .so2, .peat, .c50to100, _ => 300
  | .part2, .so2, .peat, .c100to300, t => if t.isFbc then 250 else 300
  | .part2, .so2, .peat, .over300, t => if t.isFbc then 200 else 150
  | .part2, .so2, .liquid, .c50to100, _ => 350
  | .part2, .so2, .liquid, .c100to300, _ => 200
  | .part2, .so2, .liquid, .over300, _ => 150
  -- Part 2, point 4: NOx
  | .part2, .nox, .solid, .c50to100, t => if t == .pulverisedLignite then 400 else 300
  | .part2, .nox, .solid, .c100to300, _ => 200
  | .part2, .nox, .solid, .over300, t => if t == .pulverisedLignite then 200 else 150
  | .part2, .nox, .biomass, .c50to100, _ | .part2, .nox, .peat, .c50to100, _ => 250
  | .part2, .nox, .biomass, .c100to300, _ | .part2, .nox, .peat, .c100to300, _ => 200
  | .part2, .nox, .biomass, .over300, _ | .part2, .nox, .peat, .over300, _ => 150
  | .part2, .nox, .liquid, .c50to100, _ => 300
  | .part2, .nox, .liquid, .c100to300, _ => 150
  | .part2, .nox, .liquid, .over300, _ => 100
  -- Part 2, point 7: dust
  | .part2, .dust, .biomass, .over300, _ | .part2, .dust, .peat, .over300, _ => 20
  | .part2, .dust, _, .over300, _ => 10
  | .part2, .dust, _, _, _ => 20

/-- Art. 30(2) and (3) with Annex V: the Part 2 values for plants permitted later are never
    less strict than the Part 1 values for existing plants. -/
theorem part2_le_part1 (p : Pollutant) (f : Fuel) (c : CapacityClass) (t : Technique) :
    annexVElv .part2 p f c t ≤ annexVElv .part1 p f c t := by
  cases p <;> cases f <;> cases c <;> cases t <;> decide

/-- Art. 30(2) to (4) with Annex V: the ELV for a plant of `mw` MW, if Chapter III applies. -/
def plantElv (part : AnnexVPart) (p : Pollutant) (f : Fuel) (mw : Nat) (t : Technique) :
    Option Nat :=
  (capacityClass mw).map (fun c => annexVElv part p f c t)

/-- Art. 30(5): derogation from the SO2 ELVs for at most six months on an interruption of
    low-sulphur fuel supply due to a serious shortage. -/
def lowSulphurDerogationLawful (months : Nat) (seriousShortage : Bool) : Bool :=
  seriousShortage && decide (months ≤ 6)

/-- Art. 30(6): derogation for a gas-fired plant on a sudden interruption of gas supply, for
    at most 10 days unless there is an overriding need to maintain energy supplies. -/
def gasInterruptionDerogationLawful (days : Nat) (overridingNeed : Bool) : Bool :=
  overridingNeed || decide (days ≤ 10)

/-! ## Livestock: Annex I point 6.6 (2010) and Annex Ia (2024) -/

/-- Annex I point 6.6 (2010 version) and Annex Ia: places of an installation by category. -/
structure Herd where
  /-- Breeding sows of 50 kg or more. -/
  sows : Nat
  /-- Piglets of 20 kg or less. -/
  piglets : Nat
  /-- Pigs over 20 kg up to 30 kg. -/
  weaners : Nat
  /-- Production pigs over 30 kg. -/
  productionPigs : Nat
  /-- Broilers. -/
  broilers : Nat
  /-- Laying hens. -/
  layingHens : Nat
  /-- Turkeys. -/
  turkeys : Nat
  /-- Ducks. -/
  ducks : Nat
  /-- Geese. -/
  geese : Nat
  /-- Ostriches. -/
  ostriches : Nat
  /-- Other poultry fowls. -/
  otherPoultry : Nat
  /-- Annex Ia points 1 and 3: pig rearing under organic production (Regulation 2018/848) or
      extensive (under 2 LSU per hectare and reared outside a significant time). -/
  pigsExcluded : Bool
  deriving DecidableEq, Repr

/-- Annex I point 6.6 (2010 version): all poultry places. -/
def Herd.poultryPlaces (h : Herd) : Nat :=
  h.broilers + h.layingHens + h.turkeys + h.ducks + h.geese + h.ostriches + h.otherPoultry

/-- Annex I point 6.6 (2010 version): more than 40 000 places for poultry, more than 2 000
    places for production pigs over 30 kg, or more than 750 places for sows. -/
def Herd.old66 (h : Herd) : Bool :=
  decide (40000 < h.poultryPlaces) || decide (2000 < h.productionPigs) || decide (750 < h.sows)

/-- Annex Ia and Art. 3, definition of livestock unit: pig livestock units in thousandths
    (sows 0,500, piglets 0,027, other pigs 0,300). -/
def Herd.pigMilliLsu (h : Herd) : Nat :=
  h.sows * 500 + h.piglets * 27 + (h.weaners + h.productionPigs) * 300

/-- Annex Ia: livestock units of poultry other than laying hens, in thousandths (broilers
    0,007, turkeys 0,030, ducks 0,010, geese 0,020, ostriches 0,350, other 0,001). -/
def Herd.otherPoultryMilliLsu (h : Herd) : Nat :=
  h.broilers * 7 + h.turkeys * 30 + h.ducks * 10 + h.geese * 20 + h.ostriches * 350 +
    h.otherPoultry

/-- Annex Ia: livestock units of laying hens, in thousandths (0,014). -/
def Herd.hensMilliLsu (h : Herd) : Nat := h.layingHens * 14

/-- Annex Ia: total livestock units, in thousandths, without weighting. -/
def Herd.totalMilliLsu (h : Herd) : Nat :=
  h.pigMilliLsu + h.hensMilliLsu + h.otherPoultryMilliLsu

/-- Annex Ia point 1: pigs of 350 LSU or more, unless excluded. -/
def Herd.ia1 (h : Herd) : Bool := !h.pigsExcluded && decide (350000 ≤ h.pigMilliLsu)

/-- Annex Ia point 2: only laying hens of 300 LSU or more, only other poultry of 280 LSU or
    more, or a mix including laying hens of 280 LSU or more with laying hens weighted by 0,93.
    Computed in hundred-thousandths of a LSU. -/
def Herd.ia2 (h : Herd) : Bool :=
  if h.layingHens = 0 then decide (280000 ≤ h.otherPoultryMilliLsu)
  else if h.otherPoultryMilliLsu = 0 then decide (300000 ≤ h.hensMilliLsu)
  else decide (28000000 ≤ h.hensMilliLsu * 93 + h.otherPoultryMilliLsu * 100)

/-- Annex Ia point 3: any mix of pigs or poultry of 380 LSU or more; excluded pigs do not
    count. -/
def Herd.ia3 (h : Herd) : Bool :=
  let pigs := if h.pigsExcluded then 0 else h.pigMilliLsu
  decide (380000 ≤ pigs + h.hensMilliLsu + h.otherPoultryMilliLsu)

/-- Art. 70a and Annex Ia: the installation falls within Chapter VIa. -/
def Herd.annexIa (h : Herd) : Bool := h.ia1 || h.ia2 || h.ia3

/-- Art. 70i(2) with Art. 3(5) of Directive (EU) 2024/1785 and Art. 4 of Implementing Decision
    (EU) 2026/2260: the periods run from 8 October 2026. -/
def livestockReference : Date := ⟨2026, 10, 8⟩

/-- Art. 70a with Art. 3(5) of Directive (EU) 2024/1785: Chapter VIa applies 4 years after the
    implementing act for 600 LSU or more, 5 years for 400 LSU or more and 6 years otherwise. -/
def annexIaApplication (milliLsu : Nat) : Date :=
  livestockReference.addMonths
    (if 600000 ≤ milliLsu then 48 else if 400000 ≤ milliLsu then 60 else 72)

/-- Art. 70a with Art. 3(5) of Directive (EU) 2024/1785: the earliest application date is
    8 October 2030. -/
theorem annexIaApplication_ge (m : Nat) : (⟨2030, 10, 8⟩ : Date) ≤ annexIaApplication m := by
  unfold annexIaApplication
  split
  · decide
  · split <;> decide

/-- Art. 70a and Annex I point 6.6 (2010 version): the regime of a livestock installation. -/
inductive LivestockRegime where
  /-- Chapter II under Annex I point 6.6 of the 2010 version. -/
  | chapterIIOld
  /-- Chapter VIa under Annex Ia. -/
  | chapterVIa
  /-- Neither. -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 70a with Art. 3(5) of Directive (EU) 2024/1785: before the Annex Ia date of its class
    the installation is under the 2010 point 6.6 test, afterwards under Annex Ia. -/
def livestockRegime (d : Date) (h : Herd) : LivestockRegime :=
  if annexIaApplication h.totalMilliLsu ≤ d then
    (if h.annexIa then .chapterVIa else .outside)
  else if h.old66 then .chapterIIOld else .outside

/-- Art. 70a with Art. 3(5) of Directive (EU) 2024/1785: before 8 October 2030, in particular
    on 11 December 2026, no installation is yet under Chapter VIa. -/
theorem no_chapterVIa_before_2030 (h : Herd) (d : Date) (hd : d < ⟨2030, 10, 8⟩) :
    livestockRegime d h ≠ .chapterVIa := by
  intro heq
  unfold livestockRegime at heq
  by_cases hc : annexIaApplication h.totalMilliLsu ≤ d
  · have h1 : d.toDays < (⟨2030, 10, 8⟩ : Date).toDays := hd
    have h2 : (⟨2030, 10, 8⟩ : Date).toDays ≤ (annexIaApplication h.totalMilliLsu).toDays :=
      annexIaApplication_ge _
    have h3 : (annexIaApplication h.totalMilliLsu).toDays ≤ d.toDays := hc
    omega
  · simp only [hc, ↓reduceIte] at heq
    split at heq <;> cases heq

/-! ## Arts. 79 and 79a: penalties and compensation -/

/-- Art. 79(2): national rules on the maximum administrative fine for the most serious
    infringements committed by a legal person. -/
structure PenaltyRules where
  /-- A fixed maximum, in cents. -/
  fixedMaxCents : Nat
  /-- A maximum as a share of annual Union turnover, in basis points. -/
  turnoverCapBp : Nat
  deriving DecidableEq, Repr

/-- Art. 79(2): the national maximum for an operator with the given annual Union turnover of
    the preceding financial year. -/
def nationalMax (p : PenaltyRules) (turnoverCents : Nat) : Nat :=
  max p.fixedMaxCents (turnoverCents * p.turnoverCapBp / 10000)

/-- Art. 79(2) second subparagraph: 3 % of annual Union turnover. -/
def floor3pct (turnoverCents : Nat) : Nat := turnoverCents * 300 / 10000

/-- Art. 79(2) second subparagraph, applicable from 1 July 2026 (Art. 4(1) of Directive (EU)
    2024/1785; the 2010 Art. 79 required only effective, proportionate and dissuasive
    penalties): the national maximum is at least 3 % of turnover. -/
def maxFineCompliant (d : Date) (p : PenaltyRules) (turnoverCents : Nat) : Bool :=
  if ied2Transposition ≤ d then decide (floor3pct turnoverCents ≤ nationalMax p turnoverCents)
  else true

/-- Art. 79(2): under compliant rules, the maximum is at least 3 % of turnover. -/
theorem penalty_floor (d : Date) (p : PenaltyRules) (t : Nat) (hd : ied2Transposition ≤ d)
    (h : maxFineCompliant d p t = true) : t * 3 / 100 ≤ nationalMax p t := by
  unfold maxFineCompliant at h
  simp only [hd, ↓reduceIte] at h
  have h' : floor3pct t ≤ nationalMax p t := of_decide_eq_true h
  have e : floor3pct t = t * 3 / 100 := by unfold floor3pct; omega
  omega

/-- Art. 79(2): a turnover-based maximum of 3 % or more complies whatever the turnover
    (non-vacuity witness for `penalty_floor`). -/
theorem compliant_of_bp (d : Date) (p : PenaltyRules) (t : Nat) (hp : 300 ≤ p.turnoverCapBp) :
    maxFineCompliant d p t = true := by
  unfold maxFineCompliant
  split
  · apply decide_eq_true
    unfold floor3pct nationalMax
    exact Nat.le_trans (Nat.div_le_div_right (Nat.mul_le_mul_left t hp)) (Nat.le_max_right _ _)
  · rfl

/-- Art. 79(2), counterexample: a fixed maximum of EUR 10 million does not comply for an
    operator with EUR 1 billion turnover, though it did before 1 July 2026. -/
theorem fixed_cap_fails :
    maxFineCompliant ⟨2026, 12, 11⟩ ⟨1000000000, 0⟩ 100000000000 = false ∧
      maxFineCompliant ⟨2026, 6, 30⟩ ⟨1000000000, 0⟩ 100000000000 = true := by decide

/-- Art. 79(2) and (3): a fine actually imposed is lawful if within the national maximum; the
    3 % figure is a floor for the maximum, not a minimum fine. -/
def fineWithinMax (p : PenaltyRules) (turnoverCents fineCents : Nat) : Bool :=
  decide (fineCents ≤ nationalMax p turnoverCents)

/-- Art. 79(2), counterexample: a fine of 1 % of turnover is lawful under compliant rules. -/
theorem fine_below_floor_lawful :
    fineWithinMax ⟨0, 300⟩ 100000000000 1000000000 = true ∧
      maxFineCompliant ⟨2026, 12, 11⟩ ⟨0, 300⟩ 100000000000 = true := by decide

/-- Art. 79a(1): a claim for compensation of damage to human health. -/
structure CompensationClaim where
  /-- Damage to human health has occurred. -/
  healthDamage : Bool
  /-- It results from an infringement of national measures adopted under the Directive. -/
  causedByInfringement : Bool
  /-- Date of the infringement. -/
  infringementOn : Date
  deriving DecidableEq, Repr

/-- Art. 79a(1): the individuals affected have the right to claim and obtain compensation
    (from 1 July 2026, see Assumptions). -/
def compensationRight (c : CompensationClaim) : Bool :=
  c.healthDamage && c.causedByInfringement && decide (ied2Transposition ≤ c.infringementOn)

/-- Art. 79a(3): a limitation period does not begin to run before the infringement has ceased
    and the claimant knows, or can reasonably be expected to know, of the damage. -/
def limitationStartLawful (ceased knowledge start : Date) : Bool :=
  decide (ceased ≤ start) && decide (knowledge ≤ start)

/-- Art. 79a(3): the earliest lawful start of a limitation period. -/
def earliestLimitationStart (ceased knowledge : Date) : Date :=
  if ceased ≤ knowledge then knowledge else ceased

/-- Art. 79a(3): the earliest start is lawful and every lawful start is not earlier. -/
theorem earliestLimitationStart_spec (c k s : Date) :
    limitationStartLawful c k (earliestLimitationStart c k) = true ∧
      (limitationStartLawful c k s = true → earliestLimitationStart c k ≤ s) := by
  unfold limitationStartLawful earliestLimitationStart
  by_cases h : c ≤ k
  · rw [show (if c ≤ k then k else c) = k from by simp [h]]
    simp only [Bool.and_eq_true, decide_eq_true_eq]
    exact ⟨⟨h, show k.toDays ≤ k.toDays from Nat.le_refl _⟩, fun hs => hs.2⟩
  · rw [show (if c ≤ k then k else c) = c from by simp [h]]
    simp only [Bool.and_eq_true, decide_eq_true_eq]
    have h' : k.toDays ≤ c.toDays := by
      have : ¬ c.toDays ≤ k.toDays := h
      omega
    exact ⟨⟨show c.toDays ≤ c.toDays from Nat.le_refl _, h'⟩, fun hs => hs.1⟩

/-! ### Art. 75 of 32010L0075: committee procedure -/

/-- Art. 75(1) of 32010L0075: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art75Committee : String := "a committee"

/-- Art. 75(2) of 32010L0075: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art75ExaminationProcedure : Bool := true

/-- Art. 75(2) of 32010L0075: no provision that a missing opinion bars adoption. -/
def art75NoOpinionBars : Bool := false

end EuLaw.Environment.IndustrialEmissions

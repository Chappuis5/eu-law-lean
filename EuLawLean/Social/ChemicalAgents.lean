import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 98/24/EC: chemical agents at work

Source: Council Directive 98/24/EC of 7 April 1998 on the protection of the health and safety of
workers from the risks related to chemical agents at work (fourteenth individual Directive within
the meaning of Article 16(1) of Directive 89/391/EEC), OJ L 131, 5.5.1998, p. 11,
ELI <http://data.europa.eu/eli/dir/1998/24/oj>, CELEX 31998L0024.
Version used: the consolidated text 01998L0024-20240408, retrieved from CELLAR on 11 December 2026
(<http://publications.europa.eu/resource/celex/01998L0024-20240408>), which incorporates
Directive 2007/30/EC (M1: Art. 15 deleted), Directive 2014/27/EU (M2: Art. 2(b) by reference to
Regulation 1272/2008 with point (b)(ii) deleted, references to Regulations 1907/2006 and
1272/2008 in Arts. 4(1) and 8), Regulation (EU) 2019/1243 (M3: Arts. 3(2), 12, 12a and 12b,
delegated acts) and Directive (EU) 2024/869 (M4: Annex I replaced, Annex II points 1 to 1.3
deleted). CELLAR also lists Directive 2009/148/EC, which makes no change to the consolidated text.
No later amendment is listed by CELLAR.

For the limit values before 2024, the earlier consolidated text 01998L0024-20190726 (Annex I,
marked as original text, B) and the original text 31998L0024 (Annex II) were read on CELLAR in
this run; for the 2024 changes, the
text of Directive (EU) 2024/869 (CELEX 32024L0869, OJ L, 2024/869, 19.3.2024) was read, including
its Annex II amending Annexes III and IIIa to Directive 2004/37/EC.

Checked figures and rules:
* Art. 1(1) and (2): minimum requirements where hazardous chemical agents are or may be present
  at the workplace; Art. 1(3): without prejudice to more stringent rules on carcinogens.
* Art. 2(b): (i) an agent meeting the criteria for classification within any physical or health
  hazard class of Regulation 1272/2008, whether or not classified; (ii) deleted; (iii) an agent
  that, though not meeting those criteria, may present a risk because of its properties and the
  way it is used or present, including any agent assigned an occupational exposure limit value
  under Art. 3. Art. 2(d): occupational exposure limit value, a time-weighted average in the
  breathing zone over a reference period; Art. 2(e): biological limit value.
* Art. 3(3): national limit for every indicative Union limit, taking it into account; Art. 3(5)
  and (7): national binding occupational and biological limit values based on, but not exceeding,
  the Union values; Art. 3(8): information of the Commission and the other Member States.
* Annex I in the version before 8 April 2024: inorganic lead and its compounds, 0,15 mg/m3 over
  8 hours. Annex II, point 1.1: binding biological limit value 70 ug Pb/100 ml blood; point 1.2:
  medical surveillance where lead in air exceeds 0,075 mg/m3 (40-hour weekly TWA) or a blood
  lead level above 40 ug Pb/100 ml is measured.
* Directive 2024/869, Art. 1: Annex I replaced; Annex II, points 1 to 1.3, deleted. New Annex I:
  diisocyanates (measured as NCO), 6 ug/m3 over 8 hours and 12 ug/m3 short-term, notations skin
  and dermal and respiratory sensitisation; transitional measure: 10 ug/m3 and 20 ug/m3 until
  31 December 2028. Art. 4: entry into force on the twentieth day following publication on
  19 March 2024, that is 8 April 2024; Art. 3: transposition by 9 April 2026.
* Directive 2024/869, Annex II, for lead and its inorganic compounds in Directive 2004/37/EC:
  Annex III, 0,03 mg/m3 over 8 hours (inhalable fraction), non-threshold reprotoxic substance;
  Annex IIIa, point 1.1.1: binding biological limit value 30 ug Pb/100 ml until 31 December 2028,
  with regular medical surveillance for workers above it, but below 70, because of exposure
  before 9 April 2026; point 1.1.2: 15 ug Pb/100 ml from 1 January 2029 (the transitional band is
  then 15 to 30); point 1.2: medical surveillance above 0,015 mg/m3 in air or 9 ug Pb/100 ml in
  blood, and for female workers of childbearing age above 4,5 ug Pb/100 ml or the national
  reference value.
* Art. 4: determination and assessment of risk, the seven factors of Art. 4(1), documentation and
  updating (Art. 4(2)), combined risk (Art. 4(4)), no new activity before assessment and
  preventive measures (Art. 4(5)).
* Art. 5(3): Arts. 6, 7 and 10 apply where the assessment reveals a risk; Art. 5(4): they do not
  apply where, because of the quantities, the risk is only slight and the Art. 5(1) and (2)
  measures suffice.
* Art. 6(2): substitution by preference; otherwise, in order of priority, (a) work processes and
  engineering controls, (b) collective protection at source, (c) individual protection where
  exposure cannot be prevented by other means. Art. 6(4): measurements unless adequate protection
  is demonstrated by other means; Art. 6(5): immediate remedy where a limit value is exceeded;
  Art. 6(6): physico-chemical risks, (a) prevent hazardous concentrations or, where impossible,
  (b) avoid ignition sources and (c) mitigate.
* Art. 7: action plans with drills and first aid; only essential, protected workers in the
  affected area; unprotected persons not permitted to remain.
* Art. 8(1): data, information, training and safety data sheets; Art. 8(2): contents of unmarked
  containers and pipes identifiable.
* Art. 9 and Annex III: production, manufacture and use at work of 2-naphthylamine, 4-aminodiphenyl,
  benzidine (and their salts) and 4-nitrodiphenyl prohibited, unless present in another agent or
  in waste below 0,1 % w/w; derogations of Art. 9(2) (research and testing, elimination of
  by-products and waste, intermediates in a single closed system); information of Art. 9(3).
* Art. 10(1): surveillance where the assessment reveals a risk to health and it is appropriate
  (three conditions and valid detection techniques); compulsory where a binding biological limit
  value is set in Annex II. Art. 10(2) and (3): records and access. Art. 10(4): consequences of an
  identified disease or an exceeded binding biological limit value.
* Art. 12a(2): delegation for five years from 26 July 2019, report nine months and opposition
  three months before the end of each period; Art. 12a(6): two months for objections, extended by
  two. Art. 12b: urgency procedure.
* Art. 13(1): Directives 80/1107/EEC, 82/605/EEC and 88/364/EEC repealed on the Art. 14(1) date.
  Art. 14(1): transposition by 5 May 2001. Art. 16: entry into force on the twentieth day after
  publication (5 May 1998), that is 25 May 1998.

Case law: CELLAR links only C-651/15 P VECCO, an appeal on Art. 58(2) of the REACH Regulation that
mentions this Directive; its operative part only dismisses the appeal. No judgment is relied on.
Pending proposals were not checked against their text; none is modelled.

## Assumptions
* Limit values are dated by the entry into force of the Union text that sets them (8 April 2024
  for Directive 2024/869), not by the transposition deadline (9 April 2026), which is kept as a
  separate date. Before 1998 nothing is modelled.
* Before 8 April 2024, Directive 2004/37/EC laid down the same lead values as this Directive (a
  recital of Directive 2024/869 says so); the Union series for lead is therefore one series, taken
  from this Directive until 7 April 2024 and from Directive 2004/37/EC from 8 April 2024.
* Art. 10(4), second indent: "a binding biological limit value" is read as any binding biological
  limit value set at Union level, including the lead values now in Directive 2004/37/EC: by
  Art. 1(3) this Directive applies to such agents without prejudice to the more stringent or
  specific provisions of Directive 2004/37/EC (recital 3 of Directive 2024/869).
  The compulsory surveillance of Art. 10(1), third subparagraph, is limited to Annex II, as the
  text says.
* Annex IIIa, point 1.2, of Directive 2004/37/EC: a female worker of childbearing age triggers
  surveillance above 4,5 ug Pb/100 ml, or above the national reference value where one exists
  (either threshold suffices).
* Art. 6(2): where substitution does not eliminate the risk, measures (a) and (b) are always
  applied together, and (c) is added only where they do not prevent exposure.
* Art. 6(6): measure (a) where the nature of the work allows it, otherwise (b) and (c) together.
* Art. 9(2): prevention of exposure (second subparagraph) is a condition of every derogation; the
  single closed system is required only for intermediates.
* Art. 5(4): the exemption from Art. 10 also covers the compulsory surveillance of Art. 10(1),
  third subparagraph.
* Qualitative duties (information content, action plans, records) are Boolean inputs.

## Units
Air concentrations in micrograms per cubic metre; blood lead in tenths of a microgram of lead per
100 ml of blood; concentrations in another agent in mg/kg (0,1 % w/w = 1000 mg/kg).
-/

namespace EuLaw.Social.ChemicalAgents

open EuLaw.Time

/-! ## Dates (Arts. 13, 14 and 16; Directive 2024/869) -/

/-- Art. 16: publication in OJ L 131 of 5 May 1998. -/
def published : Date := ⟨1998, 5, 5⟩

/-- Art. 16: entry into force on the twentieth day following publication. -/
def inForce : Date := ⟨1998, 5, 25⟩

/-- Art. 16: the twentieth day following 5 May 1998 is 25 May 1998. -/
theorem inForce_eq : EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-- Art. 14(1): transposition deadline, 5 May 2001. -/
def transposition : Date := ⟨2001, 5, 5⟩

/-- Art. 13(1): Directives 80/1107/EEC, 82/605/EEC and 88/364/EEC are repealed on the date of
    Art. 14(1). -/
def repealOfEarlierDirectives : Date := transposition

/-- Art. 13(1): the repeal follows entry into force. -/
theorem inForce_before_repeal : inForce < repealOfEarlierDirectives := by decide

/-- Annexes I and II, as amended: publication of Directive 2024/869 on 19 March 2024. -/
def reformPublished : Date := ⟨2024, 3, 19⟩

/-- Annexes I and II, as amended: Directive 2024/869 enters into force on 8 April 2024. -/
def reform : Date := ⟨2024, 4, 8⟩

/-- Annexes I and II, as amended: Art. 4 of Directive 2024/869, twentieth day after publication. -/
theorem reform_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce reformPublished none = reform := by
  decide

/-- Annexes I and II, as amended: Art. 3 of Directive 2024/869, transposition by 9 April 2026. -/
def reformTransposition : Date := ⟨2026, 4, 9⟩

/-- Annex I, transitional measures: last day of the transitional diisocyanate values. -/
def diisocyanatesTransitionEnd : Date := ⟨2028, 12, 31⟩

/-- Annex II as moved to Annex IIIa of Directive 2004/37/EC, point 1.1.2: first day of the
    15 ug Pb/100 ml value. -/
def leadStep2029 : Date := ⟨2029, 1, 1⟩

/-- Annex II as moved to Annex IIIa of Directive 2004/37/EC, point 1.1: exposure before
    9 April 2026 is historical exposure. -/
def historicalExposureCutoff : Date := ⟨2026, 4, 9⟩

/-- Helper for Annexes I and II: the cut-off dates are in order. -/
theorem dates_ordered :
    reform.toDays < reformTransposition.toDays ∧
    reformTransposition.toDays < diisocyanatesTransitionEnd.toDays ∧
    diisocyanatesTransitionEnd.toDays < leadStep2029.toDays := by
  decide

/-! ## Definitions (Art. 2) -/

/-- Art. 2(b)(i): groups of hazard classes of Regulation 1272/2008. Only physical and health
    hazard classes count. -/
inductive HazardGroup where
  | physical
  | health
  | environmental
  deriving DecidableEq, Repr

/-- Art. 2(a) and (b): a chemical agent at the workplace. -/
structure Agent where
  /-- Name, used to match the agents covered by an assessment (Art. 4(4)). -/
  name : String
  /-- Art. 2(b)(i): hazard groups whose classification criteria the agent meets. -/
  meetsCriteria : List HazardGroup
  /-- Art. 2(b)(i): whether it is actually classified (irrelevant to the definition). -/
  classified : Bool
  /-- Art. 2(b)(iii): risk from its properties and the way it is used or present. -/
  riskFromPropertiesAndUse : Bool
  /-- Art. 2(b)(iii): assigned an occupational exposure limit value under Art. 3. -/
  hasLimitValue : Bool
  deriving Repr

/-- Art. 2(b)(i): meets the criteria of a physical or health hazard class. -/
def Agent.meetsPhysicalOrHealth (a : Agent) : Bool :=
  a.meetsCriteria.any (fun g => g == .physical || g == .health)

/-- Art. 2(b): hazardous chemical agent, under point (i) or point (iii). -/
def Agent.isHazardous (a : Agent) : Bool :=
  a.meetsPhysicalOrHealth || a.riskFromPropertiesAndUse || a.hasLimitValue

/-- Art. 2(b)(i): "whether or not that chemical agent is classified". -/
theorem isHazardous_classification_irrelevant (a : Agent) (b : Bool) :
    ({ a with classified := b }).isHazardous = a.isHazardous := rfl

/-- Art. 2(b)(iii): every agent assigned a limit value under Art. 3 is hazardous. -/
theorem isHazardous_of_limitValue (a : Agent) (h : a.hasLimitValue = true) :
    a.isHazardous = true := by
  simp [Agent.isHazardous, h]

/-- Art. 2(b)(i): an agent meeting only environmental criteria, without risk from its use and
    without a limit value, is not hazardous within this Directive. -/
theorem environmental_only_not_hazardous :
    (Agent.mk "env" [.environmental] true false false).isHazardous = false := by decide

/-- Art. 2(d), (e): kind of limit value. -/
inductive Kind where
  /-- Art. 2(d): 8-hour time-weighted average. -/
  | eightHours
  /-- Annex I, note 4: short-term exposure limit, 15 minutes unless otherwise specified. -/
  | shortTerm
  /-- Art. 2(e), Art. 3(6): binding biological limit value. -/
  | biological
  deriving DecidableEq, Repr

/-- Annexes I and II: agents that have had a binding Union limit value under this Directive. -/
inductive LimitAgent where
  | inorganicLead
  | diisocyanates
  deriving DecidableEq, Repr

/-! ## Limit values with their dates (Art. 3, Annexes I and II) -/

/-- Art. 3(4) and (6): the instrument laying down a binding Union limit value. -/
inductive Instrument where
  /-- Annex I of this Directive. -/
  | annexI
  /-- Annex II of this Directive. -/
  | annexII
  /-- Annex III of Directive 2004/37/EC as amended by Directive 2024/869. -/
  | cmrdAnnexIII
  /-- Annex IIIa of Directive 2004/37/EC as amended by Directive 2024/869. -/
  | cmrdAnnexIIIa
  deriving DecidableEq, Repr

/-- Arts. 3(4) and 3(6): one dated binding limit value. -/
structure LimitEntry where
  /-- The agent. -/
  agent : LimitAgent
  /-- The kind of limit. -/
  kind : Kind
  /-- ug/m3 for air limits, tenths of ug Pb/100 ml for blood lead. -/
  value : Nat
  /-- Where the value is laid down. -/
  source : Instrument
  /-- First day on which the text sets the value. -/
  start : Date
  /-- Last day, if the text sets one. -/
  stop : Option Date
  deriving Repr

/-- Annexes I and II: the dated binding limit values, as read. -/
def table : List LimitEntry :=
  [ -- Annex I before 2024: inorganic lead and its compounds, 0,15 mg/m3.
    ⟨.inorganicLead, .eightHours, 150, .annexI, inForce, some ⟨2024, 4, 7⟩⟩,
    -- Annex II, point 1.1, before 2024: 70 ug Pb/100 ml.
    ⟨.inorganicLead, .biological, 700, .annexII, inForce, some ⟨2024, 4, 7⟩⟩,
    -- Directive 2004/37/EC, Annex III, from 2024: 0,03 mg/m3.
    ⟨.inorganicLead, .eightHours, 30, .cmrdAnnexIII, reform, none⟩,
    -- Directive 2004/37/EC, Annex IIIa, point 1.1.1: 30 ug Pb/100 ml until 2028.
    ⟨.inorganicLead, .biological, 300, .cmrdAnnexIIIa, reform, some diisocyanatesTransitionEnd⟩,
    -- Directive 2004/37/EC, Annex IIIa, point 1.1.2: 15 ug Pb/100 ml from 2029.
    ⟨.inorganicLead, .biological, 150, .cmrdAnnexIIIa, leadStep2029, none⟩,
    -- Annex I from 2024, transitional measures: 10 and 20 ug NCO/m3 until 2028.
    ⟨.diisocyanates, .eightHours, 10, .annexI, reform, some diisocyanatesTransitionEnd⟩,
    ⟨.diisocyanates, .shortTerm, 20, .annexI, reform, some diisocyanatesTransitionEnd⟩,
    -- Annex I from 2029: 6 and 12 ug NCO/m3.
    ⟨.diisocyanates, .eightHours, 6, .annexI, leadStep2029, none⟩,
    ⟨.diisocyanates, .shortTerm, 12, .annexI, leadStep2029, none⟩ ]

/-- Annexes I and II: whether an entry is in force on a date. -/
def LimitEntry.activeOn (e : LimitEntry) (d : Date) : Bool :=
  decide (e.start.toDays ≤ d.toDays) &&
    (match e.stop with
     | none => true
     | some s => decide (d.toDays ≤ s.toDays))

/-- Annexes I and II: no later entry for the same agent and kind is higher than an earlier one. -/
def tableAntitone : Bool :=
  table.all fun e₁ => table.all fun e₂ =>
    !(e₁.agent == e₂.agent && e₁.kind == e₂.kind && decide (e₁.start.toDays < e₂.start.toDays))
      || decide (e₂.value ≤ e₁.value)

/-- Annexes I and II: the table never raises a limit value. -/
theorem table_antitone : tableAntitone = true := by decide

/-- Annexes I and II: entries for the same agent and kind never overlap in time. -/
def tableDisjoint : Bool :=
  table.all fun e₁ => table.all fun e₂ =>
    !(e₁.agent == e₂.agent && e₁.kind == e₂.kind && decide (e₁.start.toDays < e₂.start.toDays))
      || (match e₁.stop with
          | none => false
          | some s => decide (s.toDays < e₂.start.toDays))

/-- Annexes I and II: at most one value for an agent and kind on any day. -/
theorem table_disjoint : tableDisjoint = true := by decide

/-- Annexes I and II: the value of the Union series on a date, as a closed form. -/
def seriesValue : LimitAgent → Kind → Date → Nat
  | .inorganicLead, .eightHours, d => if d.toDays < reform.toDays then 150 else 30
  | .inorganicLead, .biological, d =>
    if d.toDays < reform.toDays then 700
    else if d.toDays < leadStep2029.toDays then 300 else 150
  | .diisocyanates, .eightHours, d => if d.toDays ≤ diisocyanatesTransitionEnd.toDays then 10 else 6
  | .diisocyanates, .shortTerm, d => if d.toDays ≤ diisocyanatesTransitionEnd.toDays then 20 else 12
  | _, _, _ => 0

/-- Annexes I and II: whether a Union binding value exists for an agent and kind on a date
    (from the entry into force of this Directive). -/
def unionDefined (a : LimitAgent) (k : Kind) (d : Date) : Bool :=
  decide (inForce.toDays ≤ d.toDays) &&
  match a, k with
  | .inorganicLead, .eightHours => true
  | .inorganicLead, .biological => true
  | .diisocyanates, .eightHours => decide (reform.toDays ≤ d.toDays)
  | .diisocyanates, .shortTerm => decide (reform.toDays ≤ d.toDays)
  | _, _ => false

/-- Arts. 3(4) and 3(6): the binding Union limit value on a date, in this Directive or, for lead
    from 8 April 2024, in Directive 2004/37/EC. -/
def unionLimit (a : LimitAgent) (k : Kind) (d : Date) : Option Nat :=
  if unionDefined a k d then some (seriesValue a k d) else none

/-- Annexes I and II: whether this Directive itself lays down the value on a date. -/
def inThisDirective (a : LimitAgent) (k : Kind) (d : Date) : Bool :=
  decide (inForce.toDays ≤ d.toDays) &&
  match a, k with
  | .inorganicLead, .eightHours => decide (d.toDays < reform.toDays)
  | .inorganicLead, .biological => decide (d.toDays < reform.toDays)
  | .diisocyanates, .eightHours => decide (reform.toDays ≤ d.toDays)
  | .diisocyanates, .shortTerm => decide (reform.toDays ≤ d.toDays)
  | _, _ => false

/-- Annexes I and II: the value laid down in this Directive on a date. -/
def annexValue (a : LimitAgent) (k : Kind) (d : Date) : Option Nat :=
  if inThisDirective a k d then some (seriesValue a k d) else none

/-- Annexes I and II: the closed form agrees with the table at the first and last day of every
    entry. -/
def tableMatches : Bool :=
  table.all fun e =>
    unionLimit e.agent e.kind e.start == some e.value &&
    (match e.stop with
     | none => true
     | some s => unionLimit e.agent e.kind s == some e.value)

/-- Annexes I and II: the closed form reproduces the table. -/
theorem table_matches : tableMatches = true := by decide

/-- Helper for Annexes I and II: every series is non-increasing in time. -/
theorem seriesValue_antitone (a : LimitAgent) (k : Kind) {d₁ d₂ : Date} (h : d₁ ≤ d₂) :
    seriesValue a k d₂ ≤ seriesValue a k d₁ := by
  have h' : d₁.toDays ≤ d₂.toDays := h
  have hd := dates_ordered
  cases a <;> cases k <;> simp only [seriesValue] <;> (repeat' split) <;> omega

/-- Helper for Annexes I and II: a guarded series keeps the order of its values. -/
theorem guarded_antitone (p : Date → Bool) (f : Date → Nat)
    (hf : ∀ {d₁ d₂ : Date}, d₁ ≤ d₂ → f d₂ ≤ f d₁) {d₁ d₂ : Date} (h : d₁ ≤ d₂) {v w : Nat}
    (h₂ : (if p d₂ then some (f d₂) else none) = some v)
    (h₁ : (if p d₁ then some (f d₁) else none) = some w) : v ≤ w := by
  split at h₂ <;> split at h₁ <;> simp only [Option.some.injEq, reduceCtorEq] at h₁ h₂
  subst h₁; subst h₂; exact hf h

/-- Annexes I and II and Directive 2024/869: a later binding Union limit value is never higher
    than an earlier one for the same agent and kind. -/
theorem unionLimit_antitone (a : LimitAgent) (k : Kind) {d₁ d₂ : Date} (h : d₁ ≤ d₂)
    {v w : Nat} (h₂ : unionLimit a k d₂ = some v) (h₁ : unionLimit a k d₁ = some w) : v ≤ w :=
  guarded_antitone (unionDefined a k) (seriesValue a k) (seriesValue_antitone a k) h h₂ h₁

/-- Annexes I and II: a later value in this Directive is never higher than an earlier one. -/
theorem annexValue_antitone (a : LimitAgent) (k : Kind) {d₁ d₂ : Date} (h : d₁ ≤ d₂)
    {v w : Nat} (h₂ : annexValue a k d₂ = some v) (h₁ : annexValue a k d₁ = some w) : v ≤ w :=
  guarded_antitone (inThisDirective a k) (seriesValue a k) (seriesValue_antitone a k) h h₂ h₁

/-- Annex I and Directive 2024/869: the lead occupational limit falls from 150 to 30 ug/m3 on 8 April 2024. -/
theorem lead_limit_lowered :
    unionLimit .inorganicLead .eightHours ⟨2024, 4, 7⟩ = some 150 ∧
    unionLimit .inorganicLead .eightHours ⟨2024, 4, 8⟩ = some 30 := by decide

/-- Annex II and Directive 2024/869: the lead biological limit falls from 70 to 30 and then to
    15 ug Pb/100 ml. -/
theorem lead_biological_lowered :
    unionLimit .inorganicLead .biological ⟨2024, 4, 7⟩ = some 700 ∧
    unionLimit .inorganicLead .biological ⟨2028, 12, 31⟩ = some 300 ∧
    unionLimit .inorganicLead .biological ⟨2029, 1, 1⟩ = some 150 := by decide

/-- Annex I, as amended: the lead row was deleted from this Directive on 8 April 2024. -/
theorem lead_removed_from_annexes (d : Date) (h : reform ≤ d) (k : Kind) :
    annexValue .inorganicLead k d = none := by
  have h' : reform.toDays ≤ d.toDays := h
  cases k <;> simp [annexValue, inThisDirective] <;> omega

/-- Annex I, transitional measures: the short-term diisocyanate value is twice the 8-hour value. -/
theorem diisocyanates_stel_twice (d : Date) :
    seriesValue .diisocyanates .shortTerm d = 2 * seriesValue .diisocyanates .eightHours d := by
  simp only [seriesValue]; split <;> rfl

/-- Annex I: the binding limit values for diisocyanates did not exist before 8 April 2024. -/
theorem no_diisocyanate_limit_before (d : Date) (h : d < reform) (k : Kind) :
    unionLimit .diisocyanates k d = none := by
  have h' : d.toDays < reform.toDays := h
  cases k <;> simp [unionLimit, unionDefined] <;> omega

/-! ## National limit values (Art. 3) -/

/-- Art. 3(2) to (7): nature of the Union limit value. -/
inductive Nature where
  | indicative
  | binding
  deriving DecidableEq, Repr

/-- Art. 3(3), (5) and (7): a national limit value is valid if, for a binding Union value, it does
    not exceed it; for an indicative value it only has to exist and take it into account. -/
def nationalValid : Nature → (union national : Nat) → Bool
  | .binding, union, national => decide (national ≤ union)
  | .indicative, _, _ => true

/-- Art. 3(5) and (7): exposure within a valid national binding value is within the Union
    value. -/
theorem national_binding_protects (union national exposure : Nat)
    (hv : nationalValid .binding union national = true) (he : exposure ≤ national) :
    exposure ≤ union := by
  simp [nationalValid] at hv; omega

/-- Art. 3(3): counterexample, a national value above an indicative Union value is not excluded
    by this Directive. -/
theorem indicative_may_be_exceeded : nationalValid .indicative 10 20 = true ∧
    nationalValid .binding 10 20 = false := by decide

/-! ## Scope and risk assessment (Arts. 1 and 4) -/

/-- Art. 1(2) and Art. 4(1): a workplace and the agents present or likely to be present. -/
structure Workplace where
  /-- Agents present or that may be present. -/
  agents : List Agent
  /-- Art. 4(5): whether this is a new activity. -/
  newActivity : Bool
  deriving Repr

/-- Art. 1(2): the requirements apply where hazardous chemical agents are or may be present. -/
def applies (w : Workplace) : Bool := w.agents.any Agent.isHazardous

/-- Art. 4(1): the factors to take into consideration in the assessment. -/
inductive Factor where
  | hazardousProperties
  | supplierInformation
  | levelTypeDuration
  | circumstancesAndAmount
  | limitValues
  | preventiveMeasuresEffect
  | surveillanceConclusions
  deriving DecidableEq, Repr

/-- Art. 4(1): all seven factors. -/
def allFactors : List Factor :=
  [.hazardousProperties, .supplierInformation, .levelTypeDuration, .circumstancesAndAmount,
   .limitValues, .preventiveMeasuresEffect, .surveillanceConclusions]

/-- Art. 4: an assessment held by the employer. -/
structure Assessment where
  /-- Art. 4(4): names of the agents assessed (in combination). -/
  covers : List String
  /-- Art. 4(1): factors considered. -/
  factors : List Factor
  /-- Art. 4(2): documented in a suitable form. -/
  documented : Bool
  /-- Art. 4(3): maintenance and similar activities included. -/
  includesMaintenance : Bool
  deriving Repr

/-- Art. 4(1), (2), (3) and (4): the assessment is complete for the workplace. -/
def assessmentComplete (w : Workplace) (a : Assessment) : Bool :=
  (w.agents.filter Agent.isHazardous).all (fun g => a.covers.contains g.name) &&
  allFactors.all (fun f => a.factors.contains f) && a.documented && a.includesMaintenance

/-- Art. 4(1): an assessment is needed when a hazardous agent is present. -/
def assessmentRequired (w : Workplace) : Bool := applies w

/-- Art. 4(2): the assessment must be updated after significant changes or when surveillance
    results show it to be necessary. -/
def mustUpdate (significantChange surveillanceShowsNeed : Bool) : Bool :=
  significantChange || surveillanceShowsNeed

/-- Art. 4(5): a new activity may commence only after assessment and implementation of the
    preventive measures identified. -/
def mayCommence (w : Workplace) (assessed : Option Assessment) (measuresImplemented : Bool) :
    Bool :=
  !w.newActivity || !assessmentRequired w ||
    (match assessed with
     | some a => assessmentComplete w a && measuresImplemented
     | none => false)

/-- Art. 4(5): without an assessment, a new activity with a hazardous agent cannot start. -/
theorem no_start_without_assessment (w : Workplace) (hn : w.newActivity = true)
    (hr : assessmentRequired w = true) (m : Bool) : mayCommence w none m = false := by
  simp [mayCommence, hn, hr]

/-! ## General principles and specific measures (Arts. 5 and 6) -/

/-- Art. 5(3) and (4): whether the specific measures of Arts. 6, 7 and 10 apply. -/
def specificMeasuresApply (riskRevealed slightRiskByQuantity generalMeasuresSufficient : Bool) :
    Bool :=
  riskRevealed && !(slightRiskByQuantity && generalMeasuresSufficient)

/-- Art. 5(4): a slight risk adequately reduced by the Art. 5(1) and (2) measures excludes
    Arts. 6, 7 and 10. -/
theorem slight_risk_exempt (r : Bool) : specificMeasuresApply r true true = false := by
  cases r <;> rfl

/-- Art. 5(4): counterexample, a slight risk is not exempt if the general measures do not
    suffice. -/
theorem slight_risk_insufficient : specificMeasuresApply true true false = true := rfl

/-- Art. 6(2): the measures in their order of priority. -/
inductive Measure where
  /-- Art. 6(2), first subparagraph: substitution. -/
  | substitution
  /-- Art. 6(2)(a): work processes, engineering controls, equipment and materials. -/
  | engineering
  /-- Art. 6(2)(b): collective protection at the source of the risk. -/
  | collective
  /-- Art. 6(2)(c): individual protection, including personal protective equipment. -/
  | individual
  deriving DecidableEq, Repr

/-- Art. 6(2): priority rank, lower is preferred. -/
def Measure.rank : Measure → Nat
  | .substitution => 0
  | .engineering => 1
  | .collective => 2
  | .individual => 3

/-- Art. 6(2): facts governing the choice of measures. -/
structure Situation where
  /-- A non-hazardous or less hazardous agent or process is available. -/
  substituteAvailable : Bool
  /-- Substitution eliminates the risk. -/
  substitutionEliminates : Bool
  /-- Measures (a) and (b) prevent exposure. -/
  exposurePreventedOtherwise : Bool
  deriving Repr

/-- Art. 6(2): the measures the employer must apply, in order. -/
def measures (s : Situation) : List Measure :=
  (if s.substituteAvailable then [.substitution] else []) ++
  (if s.substituteAvailable && s.substitutionEliminates then []
   else [.engineering, .collective] ++ (if s.exposurePreventedOtherwise then [] else [.individual]))

/-- Art. 6(2): the measures come in strictly increasing rank. -/
def ranksIncreasing : List Measure → Bool
  | a :: b :: rest => decide (a.rank < b.rank) && ranksIncreasing (b :: rest)
  | _ => true

/-- Art. 6(2): the hierarchy of measures is respected in every situation. -/
theorem measures_ordered (s : Situation) : ranksIncreasing (measures s) = true := by
  cases s with
  | mk a b c => cases a <;> cases b <;> cases c <;> decide

/-- Art. 6(2)(c): individual protection only where exposure cannot be prevented by other means. -/
theorem individual_last_resort (s : Situation) (h : Measure.individual ∈ measures s) :
    s.exposurePreventedOtherwise = false := by
  cases s with
  | mk a b c => cases a <;> cases b <;> cases c <;> simp_all [measures]

/-- Art. 6(2): personal protective equipment never replaces engineering controls. -/
theorem individual_with_engineering (s : Situation) (h : Measure.individual ∈ measures s) :
    Measure.engineering ∈ measures s := by
  cases s with
  | mk a b c => cases a <;> cases b <;> cases c <;> simp_all [measures]

/-- Art. 6(4): measurements are required regularly and on any change, unless adequate
    protection is demonstrated by other means. -/
def measurementRequired (demonstratedOtherwise regularDue conditionsChanged : Bool) : Bool :=
  !demonstratedOtherwise && (regularDue || conditionsChanged)

/-- Art. 6(5): where a limit value in force in the Member State is exceeded, the employer must
    remedy the situation immediately. -/
def mustRemedyImmediately (limit exposure : Nat) : Bool := decide (limit < exposure)

/-- Art. 6(6): measures against physico-chemical risks, in order of priority. -/
inductive PhysChem where
  | preventHazardousConcentrations
  | avoidIgnitionSources
  | mitigateEffects
  deriving DecidableEq, Repr

/-- Art. 6(6): (a), or, where the nature of the work does not allow it, (b) and (c). -/
def physChemMeasures (presencePreventable : Bool) : List PhysChem :=
  if presencePreventable then [.preventHazardousConcentrations]
  else [.avoidIgnitionSources, .mitigateEffects]

/-! ## Accidents and information (Arts. 7 and 8) -/

/-- Art. 7(1): the arrangements for accidents, incidents and emergencies. -/
structure ActionPlan where
  /-- Procedures that can be put into effect. -/
  procedures : Bool
  /-- Safety drills at regular intervals. -/
  drills : Bool
  /-- First aid facilities. -/
  firstAid : Bool
  /-- Art. 7(4): warning and communication systems. -/
  warningSystems : Bool
  /-- Art. 7(5): information available to emergency services. -/
  emergencyInformation : Bool
  deriving Repr

/-- Art. 7(1), (4) and (5): the arrangements are complete. -/
def ActionPlan.complete (p : ActionPlan) : Bool :=
  p.procedures && p.drills && p.firstAid && p.warningSystems && p.emergencyInformation

/-- Art. 7(2) and (3): only workers essential to repairs, and protected, may be in the affected
    area; unprotected persons may not remain there. -/
def mayBeInAffectedArea (essential protectedWorker : Bool) : Bool := essential && protectedWorker

/-- Art. 7(3): an unprotected person may never remain in the affected area. -/
theorem unprotected_excluded (e : Bool) : mayBeInAffectedArea e false = false := by
  cases e <;> rfl

/-- Art. 8(1): the information and training provided to workers or their representatives. -/
structure Information where
  /-- Data obtained under Art. 4. -/
  assessmentData : Bool
  /-- Identity of agents, risks, limit values. -/
  agentInformation : Bool
  /-- Training on precautions. -/
  training : Bool
  /-- Access to safety data sheets. -/
  safetyDataSheets : Bool
  /-- Updated for changing circumstances. -/
  updated : Bool
  deriving Repr

/-- Art. 8(1): all items are provided and kept up to date. -/
def Information.complete (i : Information) : Bool :=
  i.assessmentData && i.agentInformation && i.training && i.safetyDataSheets && i.updated

/-- Art. 8(2): containers and pipes are either marked under Union law or their contents and
    hazards are clearly identifiable. -/
def containerCompliant (markedUnderUnionLaw contentsIdentifiable : Bool) : Bool :=
  markedUnderUnionLaw || contentsIdentifiable

/-! ## Prohibitions (Art. 9, Annex III) -/

/-- Annex III(a): the prohibited chemical agents. -/
inductive Prohibited where
  /-- EINECS 202-080-4, CAS 91-59-8, and its salts. -/
  | naphthylamine2
  /-- EINECS 202-177-1, CAS 92-67-1, and its salts. -/
  | aminodiphenyl4
  /-- EINECS 202-199-1, CAS 92-87-5, and its salts. -/
  | benzidine
  /-- EINECS 202-204-7, CAS 92-93-3. -/
  | nitrodiphenyl4
  deriving DecidableEq, Repr

/-- Annex III(a): CAS numbers. -/
def Prohibited.cas : Prohibited → String
  | .naphthylamine2 => "91-59-8"
  | .aminodiphenyl4 => "92-67-1"
  | .benzidine => "92-87-5"
  | .nitrodiphenyl4 => "92-93-3"

/-- Annex III(a): concentration limit for exemption, 0,1 % w/w, in mg/kg. -/
def Prohibited.exemptionLimit (_ : Prohibited) : Nat := 1000

/-- Annex III: how the agent is present. -/
inductive Presence where
  /-- On its own. -/
  | asSuch
  /-- In another chemical agent, at a concentration in mg/kg. -/
  | inOtherAgent (mgPerKg : Nat)
  /-- As a constituent of waste, at a concentration in mg/kg. -/
  | inWaste (mgPerKg : Nat)
  deriving DecidableEq, Repr

/-- Annex III: the prohibition applies unless the concentration in another agent or in waste is
    below the limit. -/
def prohibitedPresence (a : Prohibited) : Presence → Bool
  | .asSuch => true
  | .inOtherAgent c => decide (a.exemptionLimit ≤ c)
  | .inWaste c => decide (a.exemptionLimit ≤ c)

/-- Art. 9(2): the derogations a Member State may permit. -/
inductive Derogation where
  | researchAndTesting
  | eliminationOfByProducts
  | intermediates
  deriving DecidableEq, Repr

/-- Art. 9(1) and (2): production, manufacture or use is lawful if the presence is outside the
    prohibition, or a permitted derogation applies with exposure prevented (for intermediates, in
    a single closed system). -/
def lawfulUse (a : Prohibited) (p : Presence) (derogation : Option Derogation)
    (exposurePrevented closedSystem : Bool) : Bool :=
  !prohibitedPresence a p ||
    (match derogation with
     | none => false
     | some .intermediates => exposurePrevented && closedSystem
     | some _ => exposurePrevented)

/-- Annex III: the prohibition is monotone in the concentration. -/
theorem prohibited_mono (a : Prohibited) {c₁ c₂ : Nat} (h : c₁ ≤ c₂)
    (hp : prohibitedPresence a (.inOtherAgent c₁) = true) :
    prohibitedPresence a (.inOtherAgent c₂) = true := by
  unfold prohibitedPresence at hp ⊢
  exact decide_eq_true (Nat.le_trans (of_decide_eq_true hp) h)

/-- Art. 9(2): intermediates outside a closed system are not covered by the derogation. -/
theorem intermediates_need_closed_system (a : Prohibited) :
    lawfulUse a .asSuch (some .intermediates) true false = false := by
  cases a <;> rfl

/-- Art. 9(3): the information the competent authority requests for a derogation. -/
inductive DerogationInfo where
  | reason
  | annualQuantity
  | activitiesAndProcesses
  | numberOfWorkers
  | precautions
  | technicalAndOrganisationalMeasures
  deriving DecidableEq, Repr

/-- Art. 9(3): the six items. -/
def derogationInfo : List DerogationInfo :=
  [.reason, .annualQuantity, .activitiesAndProcesses, .numberOfWorkers, .precautions,
   .technicalAndOrganisationalMeasures]

/-! ## Health surveillance (Art. 10, Annex II) -/

/-- Annex II: agents with a binding biological limit value in this Directive on a date (inorganic
    lead until 7 April 2024; none since points 1 to 1.3 were deleted). -/
def annexIIAgents (d : Date) : List LimitAgent :=
  if inForce.toDays ≤ d.toDays && d.toDays < reform.toDays then [.inorganicLead] else []

/-- Art. 10(1), third subparagraph: health surveillance is compulsory for work with an agent
    whose binding biological limit value is set in Annex II. -/
def surveillanceCompulsory (d : Date) (a : LimitAgent) : Bool := (annexIIAgents d).contains a

/-- Art. 10(1), third subparagraph: since 8 April 2024 Annex II sets no binding biological limit
    value, so no surveillance is compulsory under that subparagraph. -/
theorem no_compulsory_surveillance_since_reform (d : Date) (h : reform ≤ d) (a : LimitAgent) :
    surveillanceCompulsory d a = false := by
  have h' : reform.toDays ≤ d.toDays := h
  have : ¬ (inForce.toDays ≤ d.toDays ∧ d.toDays < reform.toDays) := by omega
  simp [surveillanceCompulsory, annexIIAgents, this]

/-- Art. 10(1): before 8 April 2024, surveillance of work with lead was compulsory. -/
theorem lead_surveillance_compulsory_before :
    surveillanceCompulsory ⟨2020, 1, 1⟩ .inorganicLead = true := by decide

/-- Art. 10(1), first and second subparagraphs: facts on surveillance. -/
structure SurveillanceFacts where
  /-- The Art. 4 assessment reveals a risk to health. -/
  riskToHealth : Bool
  /-- An identifiable disease or adverse effect may be related to the exposure. -/
  identifiableEffect : Bool
  /-- The disease or effect is likely under the particular conditions of work. -/
  likely : Bool
  /-- The investigation technique is of low risk to workers. -/
  lowRiskTechnique : Bool
  /-- Valid techniques exist for detecting indications of the disease or effect. -/
  validDetection : Bool
  deriving Repr

/-- Art. 10(1), second subparagraph: surveillance is appropriate. -/
def SurveillanceFacts.appropriate (f : SurveillanceFacts) : Bool :=
  f.identifiableEffect && f.likely && f.lowRiskTechnique && f.validDetection

/-- Art. 10(1): surveillance is required, either as appropriate surveillance of a worker at risk
    or as compulsory surveillance under Annex II; Art. 5(4) excludes it for a slight risk. -/
def surveillanceRequired (d : Date) (agent : Option LimitAgent) (f : SurveillanceFacts)
    (specificApply : Bool) : Bool :=
  specificApply &&
    ((f.riskToHealth && f.appropriate) ||
      (match agent with
       | some a => surveillanceCompulsory d a
       | none => false))

/-- Art. 10(1): compulsory surveillance does not depend on the appropriateness conditions. -/
theorem compulsory_overrides (d : Date) (a : LimitAgent) (f : SurveillanceFacts)
    (h : surveillanceCompulsory d a = true) : surveillanceRequired d (some a) f true = true := by
  simp [surveillanceRequired, h]

/-- Art. 10(4), second indent (see Assumptions): a binding biological limit value set at Union
    level is exceeded by a measured value. -/
def bblvExceeded (d : Date) (a : LimitAgent) (measured : Nat) : Bool :=
  match unionLimit a .biological d with
  | some v => decide (v < measured)
  | none => false

/-- Art. 10(4): what follows from an identified disease or an exceeded binding biological limit
    value. -/
inductive Consequence where
  /-- The worker is informed of the personal result and advised. -/
  | informWorker
  /-- The employer reviews the Art. 4(1) assessment. -/
  | reviewAssessment
  /-- The employer reviews the Arts. 5 and 6 measures. -/
  | reviewMeasures
  /-- The employer takes into account professional advice, including alternative work. -/
  | takeAdvice
  /-- Continued surveillance and review of similarly exposed workers. -/
  | continuedSurveillance
  deriving DecidableEq, Repr

/-- Art. 10(4): the consequences. -/
def consequences (diseaseFound limitExceeded : Bool) : List Consequence :=
  if diseaseFound || limitExceeded then
    [.informWorker, .reviewAssessment, .reviewMeasures, .takeAdvice, .continuedSurveillance]
  else []

/-- Art. 10(4): an exceeded binding biological limit value always leads to a review of the
    assessment. -/
theorem exceeded_triggers_review (b : Bool) :
    Consequence.reviewAssessment ∈ consequences b true := by
  cases b <;> simp [consequences]

/-- Art. 10(2) and (3): a health and exposure record. -/
structure HealthRecord where
  /-- Summary of the surveillance results. -/
  summary : Bool
  /-- Monitoring data representative of individual exposure. -/
  monitoringData : Bool
  /-- Kept so as to permit later consultation. -/
  consultable : Bool
  deriving Repr

/-- Art. 10(3): the record contains what is required. -/
def HealthRecord.complete (r : HealthRecord) : Bool := r.summary && r.monitoringData && r.consultable

/-- Art. 10(3): who may see a record. -/
inductive Requester where
  /-- A worker, about the worker's own record or not. -/
  | worker (own : Bool)
  /-- The competent authority, on request. -/
  | competentAuthority
  deriving DecidableEq, Repr

/-- Art. 10(3): the worker has access to the worker's own record; the competent authority
    receives copies on request (and the records when the undertaking ceases to trade). -/
def mayAccess : Requester → Bool
  | .worker own => own
  | .competentAuthority => true

/-! ## Lead after Directive 2024/869 (Annex II moved to Directive 2004/37/EC) -/

/-- Annex II, point 1.2 (before 8 April 2024): medical surveillance above 75 ug/m3 in air or
    400 tenths of ug Pb/100 ml in blood. -/
def leadTriggerBefore (air pbB : Nat) : Bool := decide (75 < air) || decide (400 < pbB)

/-- Annex IIIa, point 1.2, of Directive 2004/37/EC: air or blood trigger for all workers. -/
def leadTriggerAfterGeneral (air pbB : Nat) : Bool := decide (15 < air) || decide (90 < pbB)

/-- Annex IIIa, point 1.2, of Directive 2004/37/EC: trigger for female workers of childbearing
    age, 4,5 ug Pb/100 ml or the national reference value where one exists. -/
def leadTriggerFemale (pbB : Nat) (femaleChildbearing : Bool) (nationalRef : Option Nat) : Bool :=
  femaleChildbearing &&
    (decide (45 < pbB) ||
      (match nationalRef with
       | some r => decide (r < pbB)
       | none => false))

/-- Annex II and Annex IIIa of Directive 2004/37/EC, point 1.2: the medical surveillance trigger
    for lead on a date. -/
def leadMedicalSurveillance (d : Date) (air pbB : Nat) (female : Bool) (nationalRef : Option Nat) :
    Bool :=
  if d.toDays < reform.toDays then leadTriggerBefore air pbB
  else leadTriggerAfterGeneral air pbB || leadTriggerFemale pbB female nationalRef

/-- Annex II, point 1.2, and Directive 2024/869: every exposure that triggered surveillance before
    the reform still triggers it after. -/
theorem lead_surveillance_strengthened (air pbB : Nat) (female : Bool) (r : Option Nat)
    (h : leadTriggerBefore air pbB = true) :
    leadTriggerAfterGeneral air pbB || leadTriggerFemale pbB female r = true := by
  have : leadTriggerAfterGeneral air pbB = true := by
    simp only [leadTriggerBefore, leadTriggerAfterGeneral, Bool.or_eq_true,
      decide_eq_true_eq] at h ⊢
    omega
  simp [this]

/-- Annex IIIa of Directive 2004/37/EC, points 1.1.1 and 1.1.2: upper bound of the transitional
    band (70 until 2028, 30 from 2029). -/
def historicalCap (d : Date) : Nat := if d.toDays < leadStep2029.toDays then 700 else 300

/-- Annex IIIa of Directive 2004/37/EC, points 1.1.1 and 1.1.2: a worker above the binding
    biological limit value because of exposure before 9 April 2026, but below the cap, is under
    regular medical surveillance and may be allowed to continue if the trend declines. -/
def mayContinueLeadWork (d : Date) (pbB : Nat) (historical decliningTrend : Bool) : Bool :=
  decide (pbB ≤ seriesValue .inorganicLead .biological d) ||
    (historical && decide (pbB < historicalCap d) && decliningTrend)

/-- Annex IIIa of Directive 2004/37/EC: without historical exposure, a value above the limit
    never allows continuation under the transitional rule. -/
theorem no_transition_without_history (d : Date) (pbB : Nat) (t : Bool)
    (h : seriesValue .inorganicLead .biological d < pbB) :
    mayContinueLeadWork d pbB false t = false := by
  simp [mayContinueLeadWork]; omega

/-! ## Delegated acts (Arts. 12a and 12b) -/

/-- Art. 12a(2): start of the delegation, 26 July 2019. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 12a(2): end of the `n`-th five-year period (from 0), tacitly extended. -/
def delegationPeriodEnd (n : Nat) : Date := delegationStart.addMonths (60 * (n + 1))

/-- Art. 12a(2): the report is due nine months before the end of the period. -/
def reportDeadline (n : Nat) : Date := delegationStart.addMonths (60 * (n + 1) - 9)

/-- Art. 12a(2): opposition to extension no later than three months before the end. -/
def oppositionDeadline (n : Nat) : Date := delegationStart.addMonths (60 * (n + 1) - 3)

/-- Art. 12a(2): first period, report by 26 October 2023, opposition by 26 April 2024, end on
    26 July 2024. -/
theorem first_period :
    reportDeadline 0 = ⟨2023, 10, 26⟩ ∧ oppositionDeadline 0 = ⟨2024, 4, 26⟩ ∧
    delegationPeriodEnd 0 = ⟨2024, 7, 26⟩ := by decide

/-- Art. 12a(2): the deadlines are in order in the first two periods. -/
theorem deadlines_ordered :
    reportDeadline 0 < oppositionDeadline 0 ∧ oppositionDeadline 0 < delegationPeriodEnd 0 ∧
    delegationPeriodEnd 0 < reportDeadline 1 ∧ reportDeadline 1 < oppositionDeadline 1 ∧
    oppositionDeadline 1 < delegationPeriodEnd 1 := by decide

/-- Art. 12a(6): end of the objection period, two months from notification, extended by two
    months at the initiative of the Parliament or the Council. -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 12b(1): an act under the urgency procedure applies at once and as long as no objection
    is expressed; Art. 12b(2): it is repealed after an objection. -/
def urgentActApplies (objected : Bool) : Bool := !objected

/-- Art. 17 of 31998L0024: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art17Addressees : List String := ["Member States"]

end EuLaw.Social.ChemicalAgents

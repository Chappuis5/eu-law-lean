import EuLawLean.Health.CentralisedScope
import EuLawLean.Health.Authorisation

/-!
# Advanced therapy medicinal products: Regulation (EC) No 1394/2007

Regulation (EC) No 1394/2007 of the European Parliament and of the Council of 13 November 2007
on advanced therapy medicinal products and amending Directive 2001/83/EC and Regulation (EC)
No 726/2004, OJ L 324, 10.12.2007, p. 121, ELI http://data.europa.eu/eli/reg/2007/1394/oj.

Version used: consolidated text 02007R1394-20190726 (it includes Regulation 1235/2010 on
pharmacovigilance and Regulation 2019/1243, which inserted Art. 25a on delegated acts).

Later amendment checked on CELLAR: Regulation (EU) 2026/2648 of 25 November 2026 (OJ L,
2026/2648, 3.12.2026), Art. 182, amends this Regulation; it does not repeal it. Art. 182:
* point (1): Arts. 5, 8, 17 and 20 to 23 are deleted (the Committee for Advanced Therapies is
  abolished; recital 58: ATMP assessment is integrated in the work of the CHMP);
* point (2): in Art. 9(3), fourth subparagraph, the notified body opinion is on conformity with
  Annex I to Regulation 2017/745, and the CHMP (not the CAT) may decide that it is not required;
* point (3): new Art. 7a: the adapted frameworks of Art. 31 of Directive 2026/2649 may also be
  used for a centralised MA.
Art. 182 is not among the exceptions of Art. 187 of Regulation 2026/2648, so it applies from
24 December 2028 (`packageApplies` in `Health/Regime`). The classification recommendation moves
to Art. 63 of Regulation 2026/2648 (60 days, extended by 30 days where another Union body is
consulted under Art. 63(2)).
Directive (EU) 2026/2649 does not amend this Regulation; it repeals Directive 2001/83/EC with
effect from 24 December 2028 (Art. 220(1)), and with it Art. 3(7) of that Directive, which
Art. 28(2) of this Regulation had inserted (hospital exemption). The hospital exemption is now
Art. 3 of Directive 2026/2649 (approval of manufacture and use by the competent authority,
notified to the Agency, data reported at least annually). Its definitions refer back to
Art. 2(1)(a) and (d) of this Regulation (Dir Art. 4(8), (9)); gene therapy and somatic cell
therapy medicinal products are defined in Dir Art. 4(32) and (33).

## Checked figures and rules
* Art. 2(1)(a): an ATMP is a gene therapy medicinal product, a somatic cell therapy medicinal
  product (both as defined in Part IV of Annex I to Directive 2001/83/EC) or a tissue
  engineered product.
* Art. 2(1)(b): a tissue engineered product contains or consists of engineered cells or tissues
  and is presented or used with a view to regenerating, repairing or replacing a human tissue;
  excluded: products containing or consisting exclusively of non-viable cells or tissues which do
  not act principally by pharmacological, immunological or metabolic action.
* Art. 2(1)(c): cells or tissues are engineered if substantially manipulated (Annex I
  manipulations are not substantial) or not intended for the same essential function(s) in the
  recipient as in the donor.
* Art. 2(1)(d): a combined ATMP incorporates, as an integral part, a medical device or an active
  implantable medical device, and its cellular or tissue part contains viable cells or tissues,
  or its non-viable part acts with an action primary to that of the devices.
* Art. 2(2): viable cells or tissues: their pharmacological, immunological or metabolic action
  is the principal mode of action.
* Art. 2(3): an ATMP with both autologous and allogeneic cells or tissues is for allogeneic use.
* Art. 2(4): a product that may fall within the tissue engineered and the somatic cell therapy
  definitions is a tissue engineered product.
* Art. 2(5): a product that may fall within the somatic cell therapy or tissue engineered
  definition and within the gene therapy definition is a gene therapy medicinal product.
* Art. 8 and Art. 27(3)(a) (Reg 726/2004, Annex point 1a): ATMPs are authorised centrally; the
  CHMP consults the CAT, which prepares a draft opinion (Art. 8(1)); consensus or the position
  of the majority of its members (Art. 8(2)); the draft is sent in time for the Art. 6(3)
  deadline of Reg 726/2004 (Art. 8(3)); a CHMP opinion that departs from the draft annexes a
  detailed explanation (Art. 8(4)).
* Art. 9(1), (3): the whole combined ATMP is evaluated by the Agency; a notified body asked for
  information transmits it within one month; without notified body results, the Agency seeks a
  notified body opinion unless the CAT (CHMP from 24 December 2028) decides it is not required.
* Art. 12: immediate packaging: unique donation and product codes; for autologous use, the
  unique patient identifier and "For autologous use only".
* Art. 15(4): traceability data are kept for at least 30 years after the expiry date of the
  product, or longer if the Commission so requires as a term of the MA. Art. 15(5): on
  bankruptcy or liquidation without transfer of the MA, the data go to the Agency. Art. 15(6):
  the duties of paras 1, 3 and 4 survive suspension, revocation or withdrawal of the MA.
* Art. 16(2): scientific advice fee reduced by 90 % for SMEs and 65 % for other applicants.
* Art. 17(1): scientific recommendation on ATMP classification within 60 days of receipt of the
  request, for any applicant developing a product based on genes, cells or tissues.
* Art. 19(1), (2): MA fee reduced by 50 % for a hospital or SME proving a particular public
  health interest in the Community; also for post-authorisation fees in the first year after
  the grant. Art. 19(3): also during the transitional periods. Art. 29(3): no fee for
  applications for the products covered by Art. 29(1) and (2).
* Art. 20: the CAT is established within the Agency (deleted from 24 December 2028).
* Art. 21: composition: five CHMP members (with alternates), one member per Member State not
  represented among them, two clinicians and two patients' representatives; at least two members
  with medical device expertise; members appointed for a renewable three-year term; Chairman
  elected for three years, renewable once.
* Art. 22: no financial or other interests in the biotechnology and medical device sectors that
  could affect impartiality.
* Art. 23: the CAT tasks, points (a) to (g).
* Art. 28(2) (Art. 3(7) of Directive 2001/83/EC): hospital exemption.
* Art. 29(1), (2): products legally on the market on 30 December 2008 comply by 30 December 2011,
  tissue engineered products by 30 December 2012.
* Art. 30: entry into force on the twentieth day after publication (30 December 2007); applies
  from 30 December 2008.

## Assumptions
* Membership of the gene therapy and somatic cell therapy definitions (Part IV of Annex I to
  Directive 2001/83/EC, not read in this run; from 24 December 2028 Art. 4(32) and (33) of
  Directive 2026/2649, by Art. 220(3) of that Directive) is an input. The tissue engineered
  product definition is computed from its elements. "May fall within" in Art. 2(4) and (5) is
  read as "meets".
* Annex I (manipulations that are not substantial) is not in the extracted text; whether a
  manipulation is substantial is an input.
* Art. 2(1)(b), last subparagraph: by Art. 2(2), a product with viable cells or tissues acts
  principally by pharmacological, immunological or metabolic action, so the exclusion only bites
  for products with non-viable cells or tissues only.
* Art. 2(3): an ATMP with cells or tissues of neither origin (for example a gene therapy vector)
  has no use type.
* Art. 12(a): the donation and product codes are required for ATMPs containing human cells or
  tissues (the codes of Directive 2004/23/EC only exist for such products).
* Arts. 8, 17 and 20 to 23 after 24 December 2028: the CAT exists, and Art. 17 applies, for
  events (draft opinions, requests received) dated before that day; later events follow
  Regulation 2026/2648. Art. 186(2) of that Regulation keeps only Art. 10 of Reg 726/2004 for
  pending applications.
* Art. 8(2): "the majority of its members" is a majority of all members, not of those voting.
* Art. 8(3): "in a timely manner" is modelled as a necessary condition: the draft is sent no
  later than the CHMP deadline of Art. 6(3) of Reg 726/2004 (`Authorisation.chmpDeadline`).
* Art. 15(4): "30 years after the expiry date" is counted with `Date.addMonths` (360 months);
  a longer period required by the Commission is given in whole years.
* Art. 21(1): the five CHMP members come from five different Member States, so point (b) adds
  one member for each other Member State (27 Member States: 31 members).
* Hospital exemption: the old manufacturing authorisation (Dir 2001/83 Art. 3(7), second
  subparagraph) does not count as the new hospital exemption approval (Dir 2026/2649 Art. 3(2));
  Art. 221 of Directive 2026/2649 has no transitional rule for it. The regime follows the date of
  preparation and use. The "individual medical prescription" is read, by analogy with C-544/13
  Abcur (ruling 1, on Art. 3 point 1 of Directive 2001/83, read in this run), as issued before
  the preparation for a previously identified patient; the Court did not rule on Art. 3(7).
* Arts. 16(2) and 19 derogate from Regulation 297/95, which Regulation 2026/2648 (footnote 10)
  records as repealed by Regulation 2024/568 (not read); the reductions are modelled as written.

Not modelled: Arts. 3 to 7, 10, 11, 13, 14, 18 (only by citation), Art. 24 to 26 (Annexes,
delegation, committee procedure). Pending proposals were not checked against their text; none is
modelled.
-/

namespace EuLaw.Health.AdvancedTherapies

open EuLaw.Time EuLaw.Health

/-! ## Dates -/

/-- Art. 30: publication in the Official Journal (OJ L 324, 10.12.2007). -/
def published : Date := ⟨2007, 12, 10⟩
/-- Art. 30, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := ⟨2007, 12, 30⟩
/-- Art. 30, second paragraph: the Regulation applies from 30 December 2008. -/
def appliesFrom : Date := ⟨2008, 12, 30⟩

/-- Art. 30: the twentieth day after 10 December 2007 is 30 December 2007. -/
theorem inForce_eq : published.addDays 20 = inForce := by decide

/-- Art. 182 of Regulation 2026/2648 (applicable from 24 December 2028, its Art. 187): the
    Committee for Advanced Therapies (Arts. 20 to 23) exists on date `d`. -/
def catExists (d : Date) : Bool := decide (d < packageApplies)

/-- Art. 182(1) of Regulation 2026/2648: articles of this Regulation deleted from
    24 December 2028 (Arts. 5, 8, 17 and 20 to 23). -/
def deletedArticles : List String := ["5", "8", "17", "20", "21", "22", "23"]

/-- Art. 182 of Regulation 2026/2648: article `a` of this Regulation is in force on `d`
    (Art. 7a, inserted by point (3), only from 24 December 2028). -/
def articleInForce (a : String) (d : Date) : Bool :=
  if a = "7a" then !catExists d
  else decide (inForce ≤ d) && (catExists d || !deletedArticles.contains a)

/-! ## Classification (Art. 2) -/

/-- Art. 2(1)(a): the three categories of advanced therapy medicinal products. -/
inductive Category where
  /-- Gene therapy medicinal product (Part IV of Annex I to Directive 2001/83/EC). -/
  | gene
  /-- Somatic cell therapy medicinal product (Part IV of Annex I to Directive 2001/83/EC). -/
  | somatic
  /-- Tissue engineered product (Art. 2(1)(b)). -/
  | tissue
  deriving DecidableEq, Repr

/-- Art. 2(1) to (5): the facts that decide the classification of a product. -/
structure Product where
  -- Meets the gene therapy definition (Part IV of Annex I to Dir 2001/83; Dir 2026/2649
  -- Art. 4(32) from 24 December 2028).
  geneTherapy : Bool := false
  -- Meets the somatic cell therapy definition (Part IV of Annex I to Dir 2001/83; Dir 2026/2649
  -- Art. 4(33) from 24 December 2028).
  somaticCellTherapy : Bool := false
  -- Contains or consists of cells or tissues (human or animal).
  cells : Bool := false
  -- Contains human cells or tissues (Arts. 3, 12(a), 15(3)).
  humanCells : Bool := false
  -- Art. 2(1)(c), first indent: substantial manipulation achieving the relevant
  -- characteristics (Annex I manipulations are not substantial).
  substantialManipulation : Bool := false
  -- Art. 2(1)(c), second indent: not intended for the same essential function(s) in the
  -- recipient as in the donor.
  differentEssentialFunction : Bool := false
  -- Art. 2(1)(b): presented or used with a view to regenerating, repairing or replacing a
  -- human tissue.
  regenerative : Bool := false
  -- Contains viable cells or tissues.
  viable : Bool := false
  -- Non-viable cells or tissues acting principally by pharmacological, immunological or
  -- metabolic action.
  nonViablePIM : Bool := false
  -- Art. 2(1)(d): incorporates, as an integral part, a medical device or an active
  -- implantable medical device.
  integralDevice : Bool := false
  -- Art. 2(1)(d), third indent: the non-viable cellular or tissue part acts with an action
  -- primary to that of the devices.
  nonViablePrimaryAction : Bool := false
  -- Art. 2(3): autologous and allogeneic cells or tissues.
  autologous : Bool := false
  allogeneic : Bool := false
  deriving Repr

/-- Art. 2(1)(c): the cells or tissues are engineered. -/
def engineered (p : Product) : Bool :=
  p.cells && (p.substantialManipulation || p.differentEssentialFunction)

/-- Art. 2(2): viable cells or tissues make the pharmacological, immunological or metabolic
    action the principal mode of action; non-viable ones only if they act principally so. -/
def principalPIM (p : Product) : Bool := p.viable || p.nonViablePIM

/-- Art. 2(1)(b), last subparagraph: the exclusion of products with only non-viable cells or
    tissues that do not act principally by pharmacological, immunological or metabolic action. -/
def tepExcluded (p : Product) : Bool := !principalPIM p

/-- Art. 2(1)(b): the product meets the tissue engineered product definition. -/
def isTEP (p : Product) : Bool := engineered p && p.regenerative && !tepExcluded p

/-- Art. 2(1)(a): the product meets the definition of the category `c`. -/
def fits (p : Product) : Category → Bool
  | .gene => p.geneTherapy
  | .somatic => p.somaticCellTherapy
  | .tissue => isTEP p

/-- Art. 2(1)(a): the product is an advanced therapy medicinal product. -/
def isATMP (p : Product) : Bool := fits p .gene || fits p .tissue || fits p .somatic

/-- Art. 2(4) and (5), on the three definition flags (gene, tissue, somatic): the category that
    prevails. Gene therapy prevails over both others (Art. 2(5)); tissue engineering prevails
    over somatic cell therapy (Art. 2(4)). -/
def prevails (g t s : Bool) : Category → Bool
  | .gene => g
  | .tissue => t && !g
  | .somatic => s && !t && !g

/-- Art. 2(4) and (5): the decision procedure on the three definition flags. -/
def pick (g t s : Bool) : Option Category :=
  if g then some .gene else if t then some .tissue else if s then some .somatic else none

/-- Helper for Art. 2(4) and (5): the procedure returns exactly the prevailing category. -/
theorem pick_eq_some (g t s : Bool) (c : Category) :
    pick g t s = some c ↔ prevails g t s c = true := by
  cases g <;> cases t <;> cases s <;> cases c <;> decide

/-- Helper for Art. 2(1)(a): the procedure returns nothing exactly when no definition is met. -/
theorem pick_eq_none (g t s : Bool) : pick g t s = none ↔ (g || t || s) = false := by
  cases g <;> cases t <;> cases s <;> decide

/-- Art. 2(1)(a), (4) and (5): the category of a product, `none` if it is not an ATMP. -/
def classify (p : Product) : Option Category :=
  pick (fits p .gene) (fits p .tissue) (fits p .somatic)

/-- Art. 2(4) and (5) as a relation: `c` is the category given to `p` by the priority rules. -/
def prevailsFor (p : Product) (c : Category) : Bool :=
  prevails (fits p .gene) (fits p .tissue) (fits p .somatic) c

/-- Art. 2(4) and (5): the decision procedure is correct and complete for the priority rules. -/
theorem classify_eq_some (p : Product) (c : Category) :
    classify p = some c ↔ prevailsFor p c = true :=
  pick_eq_some _ _ _ c

/-- Art. 2(1)(a): a product gets no category exactly when it is not an ATMP. -/
theorem classify_eq_none (p : Product) : classify p = none ↔ isATMP p = false :=
  pick_eq_none _ _ _

/-- Art. 2(4) and (5): the classification is a function: at most one category prevails. -/
theorem prevails_unique (p : Product) {c d : Category} (hc : prevailsFor p c = true)
    (hd : prevailsFor p d = true) : c = d := by
  have h1 := (classify_eq_some p c).2 hc
  have h2 := (classify_eq_some p d).2 hd
  rw [h1] at h2
  exact Option.some.inj h2

/-- Art. 2(1)(a), (4) and (5): every ATMP gets a category. -/
theorem prevails_exists (p : Product) (h : isATMP p = true) : ∃ c, prevailsFor p c = true := by
  cases hc : classify p with
  | none => rw [(classify_eq_none p).1 hc] at h; contradiction
  | some c => exact ⟨c, (classify_eq_some p c).1 hc⟩

/-- Art. 2(4) and (5): exactly one category for every ATMP. -/
theorem prevails_existsUnique (p : Product) (h : isATMP p = true) :
    ∃ c, prevailsFor p c = true ∧ ∀ d, prevailsFor p d = true → d = c := by
  obtain ⟨c, hc⟩ := prevails_exists p h
  exact ⟨c, hc, fun d hd => prevails_unique p hd hc⟩

/-- Art. 2(1)(a): the category given always meets its own definition. -/
theorem classify_fits (p : Product) {c : Category} (h : classify p = some c) :
    fits p c = true := by
  have := (classify_eq_some p c).1 h
  revert this
  unfold prevailsFor prevails
  cases c <;> simp_all

/-- Art. 2(4): a product meeting both the tissue engineered and the somatic cell therapy
    definitions (and not the gene therapy one) is a tissue engineered product. -/
theorem art2_4 (p : Product) (ht : isTEP p = true) (hg : p.geneTherapy = false) :
    classify p = some .tissue := by
  simp [classify, pick, fits, ht, hg]

/-- Art. 2(5): a gene therapy medicinal product stays one whatever other definition it meets. -/
theorem art2_5 (p : Product) (hg : p.geneTherapy = true) : classify p = some .gene := by
  simp [classify, pick, fits, hg]

/-- Art. 2(4): somatic cell therapy is given only when no other definition is met. -/
theorem somatic_only_if_alone (p : Product) (h : classify p = some .somatic) :
    p.geneTherapy = false ∧ isTEP p = false := by
  have := (classify_eq_some p .somatic).1 h
  simp [prevailsFor, prevails, fits] at this
  exact ⟨this.2, this.1.2⟩

/-- Art. 2(4): engineered viable cells presented both for tissue repair and for their
    pharmacological action (a witness for both definitions). -/
def dualWitness : Product :=
  { somaticCellTherapy := true, cells := true, substantialManipulation := true,
    regenerative := true, viable := true }

/-- Art. 2(4), non-vacuity: a product meeting both the tissue engineered and the somatic cell
    therapy definitions exists, and it is classified as a tissue engineered product. -/
theorem art2_4_witness : ∃ p : Product, isTEP p = true ∧ p.somaticCellTherapy = true ∧
    classify p = some .tissue :=
  ⟨dualWitness, rfl, rfl, rfl⟩

/-- Art. 2(4), counterexample: meeting the somatic cell therapy definition does not make a
    product a somatic cell therapy medicinal product. -/
theorem somatic_definition_not_enough :
    ¬ ∀ p : Product, p.somaticCellTherapy = true → classify p = some .somatic := by
  intro h
  have := h dualWitness rfl
  exact absurd this (by decide)

/-- Art. 2(1)(b) with Art. 2(2): a product with viable cells or tissues is never caught by the
    non-viable exclusion. -/
theorem viable_not_excluded (p : Product) (h : p.viable = true) : tepExcluded p = false := by
  simp [tepExcluded, principalPIM, h]

/-- Art. 2(1)(b): a product with only non-viable cells or tissues that do not act principally by
    pharmacological, immunological or metabolic action is not a tissue engineered product. -/
theorem nonViable_excluded (p : Product) (hv : p.viable = false) (hn : p.nonViablePIM = false) :
    isTEP p = false := by
  simp [isTEP, tepExcluded, principalPIM, hv, hn]

/-- Art. 2(1)(c): without substantial manipulation and with the same essential function, cells
    are not engineered, so the product is not a tissue engineered product. -/
theorem not_engineered_not_TEP (p : Product) (hs : p.substantialManipulation = false)
    (hf : p.differentEssentialFunction = false) : isTEP p = false := by
  simp [isTEP, engineered, hs, hf]

/-! ## Combined ATMPs and use type (Art. 2(1)(d) and Art. 2(3)) -/

/-- Art. 2(1)(d): the product is a combined ATMP. -/
def isCombined (p : Product) : Bool :=
  isATMP p && p.integralDevice && (p.viable || p.nonViablePrimaryAction)

/-- Art. 2(3): the use type of an ATMP. -/
inductive Use where
  | autologous
  | allogeneic
  /-- No human cells or tissues of either origin (assumption). -/
  | neither
  deriving DecidableEq, Repr

/-- Art. 2(3): an ATMP with both autologous and allogeneic cells or tissues is for allogeneic
    use. -/
def useOf (p : Product) : Use :=
  if p.allogeneic then .allogeneic else if p.autologous then .autologous else .neither

/-- Art. 2(3): mixed products are for allogeneic use. -/
theorem mixed_allogeneic (p : Product) (_ha : p.autologous = true) (hb : p.allogeneic = true) :
    useOf p = .allogeneic := by
  simp [useOf, hb]

/-- Art. 2(1)(a), (d) and (3): the full classification of an ATMP. -/
structure Classification where
  /-- Art. 2(1)(a), (4) and (5). -/
  category : Category
  /-- Art. 2(1)(d). -/
  combined : Bool
  /-- Art. 2(3). -/
  use : Use
  deriving DecidableEq, Repr

/-- Art. 2: the classification of a product, `none` if it is not an ATMP. -/
def classification (p : Product) : Option Classification :=
  (classify p).map fun c => ⟨c, isCombined p, useOf p⟩

/-- Art. 2(1)(d): a combined ATMP is first of all an ATMP. -/
theorem combined_isATMP (p : Product) (h : isCombined p = true) : isATMP p = true := by
  simp only [isCombined, Bool.and_eq_true] at h
  exact h.1.1

/-- Art. 12: particulars on the immediate packaging, in addition to Art. 55(2) and (3) of
    Directive 2001/83/EC. -/
inductive Particular where
  /-- Art. 12(a): unique donation and product codes (Art. 8(2) of Directive 2004/23/EC). -/
  | donationAndProductCodes
  /-- Art. 12(b): unique patient identifier. -/
  | patientIdentifier
  /-- Art. 12(b): the statement "For autologous use only". -/
  | autologousOnlyStatement
  deriving DecidableEq, Repr

/-- Art. 12: the particulars required on the immediate packaging of an ATMP. -/
def immediatePackaging (p : Product) : List Particular :=
  (if p.humanCells then [.donationAndProductCodes] else []) ++
  (if useOf p = .autologous then [.patientIdentifier, .autologousOnlyStatement] else [])

/-- Art. 12(b) with Art. 2(3): a mixed autologous and allogeneic product does not carry the
    "For autologous use only" statement. -/
theorem mixed_no_autologous_statement (p : Product) (hb : p.allogeneic = true) :
    Particular.autologousOnlyStatement ∉ immediatePackaging p := by
  simp [immediatePackaging, useOf, hb]

/-! ## Centralised authorisation (Art. 8, Art. 27(3)(a)) -/

/-- Art. 27(3)(a) (Reg 726/2004, Annex point 1a; Reg 2026/2648, Annex I point 2): the facts
    relevant to the scope of the centralised procedure. -/
def toScope (p : Product) : Scope.Product := { atmp := isATMP p }

/-- Art. 27(3)(a) and Art. 28(4): every ATMP must be authorised centrally, under the old and the
    new law. -/
theorem centralised_mandatory (p : Product) (h : isATMP p = true) (d : Date) :
    Scope.access (toScope p) d = .mandatory := by
  unfold Scope.access toScope
  cases regimeOf d <;> simp [Scope.mandatoryOld, Scope.mandatoryNew, h]

/-- Art. 8(1) and Art. 23(a): the committees that may draft the opinion on an ATMP. -/
inductive Committee where
  /-- Committee for Advanced Therapies (Art. 20). -/
  | cat
  /-- Committee for Medicinal Products for Human Use. -/
  | chmp
  deriving DecidableEq, Repr

/-- Art. 8(1) and Art. 23(a), deleted by Art. 182(1) of Regulation 2026/2648: the CAT drafts the
    opinion until 23 December 2028; afterwards the CHMP assesses ATMPs alone. -/
def draftingCommittee (d : Date) : Committee := if catExists d then .cat else .chmp

/-- Art. 9(3), fourth subparagraph, as amended by Art. 182(2) of Regulation 2026/2648: the
    committee that may waive the notified body opinion. -/
def waivingCommittee (d : Date) : Committee := if catExists d then .cat else .chmp

/-- Art. 8(2): without consensus, the CAT adopts the position of the majority of its members. -/
def catAdopts (consensus : Bool) (inFavour members : Nat) : Bool :=
  consensus || decide (members < 2 * inFavour)

/-- Art. 8(3): the CAT draft opinion reaches the CHMP in time for the Art. 6(3) deadline of
    Regulation 726/2004 (application received on `start`, `clockStop` days, accelerated or not). -/
def draftInTime (start : Date) (clockStop : Nat) (accelerated : Bool) (sent : Date) : Bool :=
  decide (sent ≤ Authorisation.chmpDeadline .old start clockStop accelerated)

/-- Art. 8(4): a CHMP opinion departing from the CAT draft must annex a detailed explanation. -/
def explanationRequired (catDraftFavourable chmpFavourable : Bool) : Bool :=
  catDraftFavourable != chmpFavourable

/-- Art. 8(3): the standard deadline is 210 days after a valid application (Art. 6(3) of
    Regulation 726/2004), plus clock stops. -/
theorem draftInTime_standard (start sent : Date) :
    draftInTime start 0 false sent = decide (sent ≤ start.addDays 210) := rfl

/-- Art. 9(3), third subparagraph: the notified body transmits the requested information within
    one month. -/
def notifiedBodyDeadline (request : Date) : Date := request.addMonths 1

/-- Art. 9(3), fourth subparagraph: the Agency must seek a notified body opinion on the device
    part of a combined ATMP. -/
def notifiedBodyOpinionNeeded (p : Product) (resultsIncluded committeeWaives : Bool) : Bool :=
  isCombined p && !resultsIncluded && !committeeWaives

/-- Art. 23: the tasks of the CAT, points (a) to (g). -/
inductive Task where
  | draftOpinion | classificationAdvice | adviceToCHMP | adviceOnRequest
  | documents | innovationExpertise | scientificAdvice
  deriving DecidableEq, Repr

/-- Art. 23, deleted by Art. 182(1) of Regulation 2026/2648: the tasks of the CAT on date `d`. -/
def catTasks (d : Date) : List Task :=
  if catExists d then
    [.draftOpinion, .classificationAdvice, .adviceToCHMP, .adviceOnRequest, .documents,
      .innovationExpertise, .scientificAdvice]
  else []

/-- Art. 182(1) of Regulation 2026/2648: from 24 December 2028 the CAT has no task and the CHMP
    drafts the opinion. -/
theorem cat_abolished (d : Date) (h : packageApplies ≤ d) :
    catTasks d = [] ∧ draftingCommittee d = .chmp := by
  have : ¬ d < packageApplies := Nat.not_lt.mpr h
  simp [catTasks, draftingCommittee, catExists, this]

/-! ## Committee for Advanced Therapies (Arts. 20 to 22) -/

/-- Art. 21(1): number of members of the CAT for `n` Member States (points (a) to (d)). -/
def catMembers (n : Nat) : Nat := 5 + (n - 5) + 2 + 2

/-- Art. 21(1): with 27 Member States, the CAT has 31 members. -/
theorem catMembers_27 : catMembers 27 = 31 := rfl

/-- Art. 21(1): the CAT has four members more than there are Member States (when there are at
    least five). -/
theorem catMembers_eq (n : Nat) (h : 5 ≤ n) : catMembers n = n + 4 := by
  unfold catMembers; omega

/-- Art. 21(2), second subparagraph: at least two members (and two alternates) with expertise
    in medical devices. -/
def deviceExpertiseOk (membersWithExpertise alternatesWithExpertise : Nat) : Bool :=
  decide (2 ≤ membersWithExpertise) && decide (2 ≤ alternatesWithExpertise)

/-- Art. 21(2) and Art. 22: a person may sit on the CAT if qualified in ATMPs and without
    interests in the biotechnology or medical device sectors that could affect impartiality. -/
def memberEligible (qualified conflictingInterest : Bool) : Bool :=
  qualified && !conflictingInterest

/-- Art. 21(3): term of office of members, in years (renewable). -/
def memberTermYears : Nat := 3

/-- Art. 21(4): the Chairman may serve a term only if fewer than two terms were served (three
    years, renewable once). -/
def chairMayServe (termsServed : Nat) : Bool := decide (termsServed < 2)

/-- Art. 21(4): a Chairman serves at most six years. -/
theorem chair_max_six (k : Nat) (h : chairMayServe k = true) : 3 * (k + 1) ≤ 6 := by
  simp [chairMayServe] at h; omega

/-! ## Traceability (Art. 15) -/

/-- Art. 15(4): end of the period during which the MA holder keeps the traceability data:
    30 years after the expiry date of the product, or longer (`termYears`) if required by the
    Commission as a term of the MA. -/
def retentionEnd (expiry : Date) (termYears : Nat) : Date :=
  expiry.addMonths (12 * max 30 termYears)

/-- Art. 15(4): the data are kept at least 30 years after the expiry date. -/
theorem retention_at_least_30 {expiry : Date} (hv : expiry.Valid) (termYears : Nat) :
    expiry.addMonths 360 ≤ retentionEnd expiry termYears :=
  addMonths_le_addMonths hv (Nat.mul_le_mul_left 12 (Nat.le_max_left 30 termYears))

/-- Art. 15(4): a longer term in the MA never shortens the retention period. -/
theorem retention_mono {expiry : Date} (hv : expiry.Valid) {a b : Nat} (h : a ≤ b) :
    retentionEnd expiry a ≤ retentionEnd expiry b := by
  unfold retentionEnd
  apply addMonths_le_addMonths hv
  apply Nat.mul_le_mul_left
  omega

/-- Art. 15(5) and (6): who keeps the traceability data. -/
inductive Keeper where
  | holder
  | agency
  deriving DecidableEq, Repr

/-- Art. 15(5) and (6): the data stay with the holder (also after suspension, revocation or
    withdrawal of the MA), except on bankruptcy or liquidation without transfer of the MA, when
    they go to the Agency (with a transfer, the new holder is the holder). -/
def keeper (insolvent transferred : Bool) : Keeper :=
  if insolvent && !transferred then .agency else .holder

/-- Art. 15(6): status of the MA. -/
inductive MAStatus where
  | valid | suspended | revoked | withdrawn
  deriving DecidableEq, Repr

/-- Art. 15(6): the duties of Art. 15(1), (3) and (4) apply to the holder whatever the status of
    the MA. -/
def traceabilityDutyApplies (_s : MAStatus) : Bool := true

/-! ## Incentives: fees (Arts. 16, 19, 29(3)) -/

/-- Art. 16(2): reduction of the scientific advice fee, in basis points. -/
def adviceReductionBp : Bool → Nat
  | true => 9000
  | false => 6500

/-- Art. 16(2): scientific advice fee after reduction (amounts in cents; `sme` for small and
    medium-sized enterprises). -/
def adviceFee (fee : Nat) (sme : Bool) : Nat := fee - fee * adviceReductionBp sme / 10000

/-- Art. 16(2): SMEs never pay more than other applicants. -/
theorem adviceFee_sme_le (fee : Nat) : adviceFee fee true ≤ adviceFee fee false := by
  show fee - fee * 9000 / 10000 ≤ fee - fee * 6500 / 10000
  exact Nat.sub_le_sub_left (Nat.div_le_div_right (Nat.mul_le_mul_left fee (by decide))) fee

/-- Art. 19(1): the applicant is a hospital or an SME and proves a particular public health
    interest in the Community. -/
def art19Eligible (hospitalOrSME publicHealthInterest : Bool) : Bool :=
  hospitalOrSME && publicHealthInterest

/-- Art. 19(1) and Art. 29(3): the MA fee (in cents) for an ATMP: none for products covered by
    the transitional periods, half for an eligible applicant (also during the transitional
    periods, Art. 19(3)). -/
def maFee (fee : Nat) (hospitalOrSME publicHealthInterest transitional : Bool) : Nat :=
  if transitional then 0
  else if art19Eligible hospitalOrSME publicHealthInterest then fee - fee * 5000 / 10000
  else fee

/-- Art. 19(2): fees for post-authorisation activities in the first year after the grant are
    also halved for an eligible applicant. -/
def postAuthFee (fee : Nat) (granted activity : Date) (hospitalOrSME publicHealthInterest : Bool) :
    Nat :=
  if art19Eligible hospitalOrSME publicHealthInterest && decide (activity < granted.addMonths 12)
  then fee - fee * 5000 / 10000 else fee

/-- Arts. 16(2), 19 and 29(3): the fee reductions never increase a fee. -/
theorem maFee_le (fee : Nat) (a b c : Bool) : maFee fee a b c ≤ fee := by
  unfold maFee; split
  · exact Nat.zero_le _
  · split
    · exact Nat.sub_le _ _
    · exact Nat.le_refl _

/-! ## Classification recommendation (Art. 17; Art. 63 of Regulation 2026/2648) -/

/-- Art. 17(1) and Art. 63(1) of Regulation 2026/2648: who asks for a recommendation. -/
inductive Requester where
  | developer
  | competentAuthority
  | commission
  deriving DecidableEq, Repr

/-- Art. 17(1): until 23 December 2028, any applicant developing a product based on genes,
    cells or tissues; from 24 December 2028 (Art. 63(1) of Regulation 2026/2648) a developer, a
    competent authority or the Commission, for a product that may fall within Annex I. -/
def mayRequest (received : Date) (r : Requester) (geneCellTissueBased mayFallInAnnexI : Bool) :
    Bool :=
  if catExists received then r == .developer && geneCellTissueBased else mayFallInAnnexI

/-- Art. 17(1): the recommendation is delivered within 60 days after receipt of the request;
    from 24 December 2028, Art. 63(1) of Regulation 2026/2648: 60 days, extended by 30 days
    where another Union body is consulted under Art. 63(2). -/
def recommendationDeadline (received : Date) (consultation : Bool) : Date :=
  if catExists received then received.addDays 60
  else received.addDays (if consultation then 90 else 60)

/-- Art. 17(1): the deadline is never earlier than 60 days after receipt. -/
theorem recommendation_sixty (received : Date) (c : Bool) :
    received.addDays 60 ≤ recommendationDeadline received c := by
  unfold recommendationDeadline
  split
  · exact Date.addDays_mono _ (Nat.le_refl _)
  · split
    · exact Date.addDays_mono _ (by decide)
    · exact Date.addDays_mono _ (Nat.le_refl _)

/-! ## Hospital exemption (Art. 28(2); Art. 3 of Directive 2026/2649) -/

/-- Art. 28(2) (Art. 3(7) of Directive 2001/83/EC) and Art. 3(1) of Directive 2026/2649: the
    facts of a hospital preparation. -/
structure HospitalUse where
  nonRoutine : Bool
  -- Specific quality standards (old); requirements equivalent to GMP and traceability (new).
  qualityStandards : Bool
  -- Prepared and used within the same Member State.
  sameMemberState : Bool
  inHospital : Bool
  exclusiveResponsibilityOfPractitioner : Bool
  -- Individual medical prescription for a custom-made product for an individual patient,
  -- issued before the preparation (assumption by analogy with C-544/13).
  individualPrescription : Bool
  -- Old law: manufacturing authorised by the competent authority.
  manufacturingAuthorised : Bool := false
  -- New law: hospital exemption approval of manufacture and use (Dir 2026/2649 Art. 3(2)).
  hospitalExemptionApproval : Bool := false
  deriving Repr

/-- Art. 28(2) and Art. 3(1) of Directive 2026/2649: the common conditions. -/
def hospitalConditions (h : HospitalUse) : Bool :=
  h.nonRoutine && h.qualityStandards && h.sameMemberState && h.inHospital &&
    h.exclusiveResponsibilityOfPractitioner && h.individualPrescription

/-- Art. 28(2) (Art. 3(7) of Directive 2001/83/EC, until 23 December 2028) and Art. 3(1) and (2)
    of Directive 2026/2649 (from 24 December 2028): the hospital exemption applies on date `d`. -/
def hospitalExempt (d : Date) (h : HospitalUse) : Bool :=
  hospitalConditions h &&
    (if d < packageApplies then h.manufacturingAuthorised else h.hospitalExemptionApproval)

/-- Art. 28(4) (Art. 6(1) of Directive 2001/83/EC) with Art. 27(3)(a): an ATMP needs a
    centralised MA unless it is hospital-exempt. -/
def needsCentralisedMA (d : Date) (p : Product) (h : HospitalUse) : Bool :=
  isATMP p && !hospitalExempt d h

/-- Art. 28(2): a product not prepared within the same Member State is never exempt. -/
theorem crossBorder_not_exempt (d : Date) (h : HospitalUse) (hs : h.sameMemberState = false) :
    hospitalExempt d h = false := by
  simp [hospitalExempt, hospitalConditions, hs]

/-- Art. 3(2) of Directive 2026/2649: from 24 December 2028, an old manufacturing authorisation
    alone no longer exempts. -/
theorem old_authorisation_insufficient (d : Date) (hd : packageApplies ≤ d) (h : HospitalUse)
    (ha : h.hospitalExemptionApproval = false) : hospitalExempt d h = false := by
  have : ¬ d < packageApplies := Nat.not_lt.mpr hd
  simp [hospitalExempt, this, ha]

/-! ## Transitional periods (Art. 29) -/

/-- Art. 29(1) and (2): the date by which an ATMP legally on the market on 30 December 2008 must
    comply with this Regulation. -/
def complianceDeadline : Category → Date
  | .tissue => ⟨2012, 12, 30⟩
  | _ => ⟨2011, 12, 30⟩

/-- Art. 29: tissue engineered products had one more year. -/
theorem tissue_later (c : Category) : complianceDeadline c ≤ complianceDeadline .tissue := by
  cases c <;> decide

/-- Art. 29: both transitional periods end after the date of application (Art. 30). -/
theorem transitional_after_application (c : Category) : appliesFrom < complianceDeadline c := by
  cases c <;> decide

/-! ### Art. 87 of 32004R0726: committee procedure -/

/-- Art. 87(1) of 32004R0726: the Commission is assisted by the Standing Committee on Medicinal Products for Human Use established by Article 121 of Directive 2001/83/EC, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art87Committee : String := "the Standing Committee on Medicinal Products for Human Use established by Article 121 of Directive 2001/83/EC"

/-- Art. 87(2) of 32004R0726: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art87ExaminationProcedure : Bool := true

/-- Art. 87(2) of 32004R0726: no provision that a missing opinion bars adoption. -/
def art87NoOpinionBars : Bool := false

/-! ### Art. 129 of 32001L0083: entry into force -/

/-- Art. 129 of 32001L0083: publication in the Official Journal on 28 November 2001. -/
def art129Publication : EuLaw.Time.Date := ⟨2001, 11, 28⟩

/-- Art. 129 of 32001L0083: entry into force on the twentieth day following its publication, that is 18 December 2001. -/
def art129EntryIntoForce : EuLaw.Time.Date := ⟨2001, 12, 18⟩

/-- Art. 130 of 32001L0083: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art130Addressees : List String := ["Member States"]

/-! ### Art. 88 of 32004R0726: repeal -/

/-- Art. 88 of 32004R0726: Regulation (EEC) No 2309/93/EC is repealed. -/
def art88Repealed : String := "Regulation (EEC) No 2309/93/EC"

end EuLaw.Health.AdvancedTherapies

/-!
# Directive 2009/147/EC (Birds Directive): special protection areas, general protection and
  derogations, Arts. 4, 5 and 9

Source: consolidated version 02009L0147-20190626 (CELLAR,
<http://publications.europa.eu/resource/celex/02009L0147-20190626>), last amended by Regulation
(EU) 2019/1010 (Art. 12 reporting aligned with Art. 17 of the Habitats Directive, every six
years). No later amendment on 10 December 2026. Pending proposal, not modelled: COM(2025) 984
(environmental omnibus), whose Council compromise of 9 June 2026 would amend Art. 5.

* Art. 4(1): species of Annex I are the subject of special conservation measures concerning
  their habitat; Member States classify the most suitable territories in number and size as
  special protection areas (SPA). Art. 4(2): similar measures for regularly occurring migratory
  species not in Annex I. Art. 4(4) first sentence is replaced, for SPAs, by Art. 6(2) to (4) of
  the Habitats Directive (its Art. 7); see `Natura2000`.
* Art. 5: general system of protection for all wild birds, prohibiting in particular (a)
  deliberate killing or capture, (b) deliberate destruction of or damage to nests and eggs,
  (c) taking eggs, (d) deliberate significant disturbance during breeding and rearing, (e) keeping
  birds of species whose hunting is prohibited.
* Art. 9(1): Member States may derogate from Arts. 5 to 8 where there is no other satisfactory
  solution, for: (a) public health and safety, air safety, preventing serious damage to crops,
  livestock, forests, fisheries and water, protection of flora and fauna; (b) research and
  teaching, re-population, re-introduction and breeding; (c) under strictly supervised conditions
  and on a selective basis, the capture, keeping or other judicious use of certain birds in small
  numbers. Art. 9(2): the derogation specifies species, means, conditions of risk and time and
  place, the authority, and the controls. Art. 9(3): annual report.
* RED III (Art. 16f of Directive 2018/2001 as inserted by 2023/2413): renewable energy plants are
  presumed to serve public health and safety for Art. 9(1)(a).

Assumptions: Annex I listing is per species (no population exceptions in Annex I); the reasons
are inputs. Arts. 7 (hunting, Annex II) and 8 (methods) are not modelled.
-/

namespace EuLaw.Environment.Birds

/-- A small set of bird species. -/
inductive Bird where
  /-- Haliaeetus albicilla (Annex I). -/
  | whiteTailedEagle
  /-- Aquila chrysaetos (Annex I). -/
  | goldenEagle
  /-- Milvus milvus (Annex I). -/
  | redKite
  /-- Ciconia ciconia (Annex I). -/
  | whiteStork
  /-- Grus grus (Annex I). -/
  | commonCrane
  /-- Buteo buteo (not in Annex I). -/
  | commonBuzzard
  /-- Phalacrocorax carbo (not in Annex I). -/
  | greatCormorant
  deriving DecidableEq, Repr

/-- Annex I (checked against the consolidated text). -/
def Bird.annexI : Bird → Bool
  | .commonBuzzard | .greatCormorant => false
  | _ => true

/-- Art. 4(1): the species triggers SPA classification of the most suitable territories. -/
def Bird.spaTrigger (b : Bird) : Bool := b.annexI

/-- Art. 9(1) reasons. -/
inductive Art9Reason where
  /-- (a) public health and safety. -/
  | a_publicHealthSafety
  /-- (a) air safety. -/
  | a_airSafety
  /-- (a) preventing serious damage to crops, livestock, forests, fisheries and water. -/
  | a_seriousDamage
  /-- (a) protection of flora and fauna. -/
  | a_floraFauna
  /-- (b) research, teaching, re-population, re-introduction, breeding. -/
  | b_research
  /-- (c) judicious use of certain birds in small numbers. -/
  | c_judiciousUse
  deriving DecidableEq, Repr

/-- An Art. 9 derogation. -/
structure Art9Derogation where
  reason : Art9Reason
  /-- No other satisfactory solution. -/
  noOtherSatisfactorySolution : Bool
  /-- Art. 9(2): the decision specifies species, means, risk conditions, time and place,
      authority and controls. -/
  specifiesArt9_2 : Bool
  /-- For (c): strictly supervised, selective, small numbers. -/
  strictlySupervisedSmallNumbers : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(1) and (2): a valid derogation. -/
def Art9Derogation.valid (g : Art9Derogation) : Bool :=
  g.noOtherSatisfactorySolution && g.specifiesArt9_2 &&
    (g.reason != .c_judiciousUse || g.strictlySupervisedSmallNumbers)

/-- Art. 5(a) and Art. 9: the deliberate killing of a wild bird is lawful only under a valid
    derogation (Art. 7 hunting of Annex II species aside). -/
def killingLawful (g : Option Art9Derogation) : Bool := g.any Art9Derogation.valid

/-- Art. 5 protects all wild birds, Annex I or not (`killingLawful` does not depend on the
    species): killing without a derogation is unlawful. -/
theorem killing_needs_derogation : killingLawful none = false := rfl

/-- An Art. 9 derogation requires that no other satisfactory solution exists. -/
theorem art9_needs_no_alternative (g : Art9Derogation) (h : g.valid = true) :
    g.noOtherSatisfactorySolution = true := by
  simp only [Art9Derogation.valid, Bool.and_eq_true] at h
  exact h.1.1

/-! ### Art. 16a of 32009L0147: committee procedure -/

/-- Art. 16a(1) of 32009L0147: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art16aCommittee : String := "a committee"

/-- Art. 16a(2) of 32009L0147: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art16aExaminationProcedure : Bool := true

/-- Art. 16a(2) of 32009L0147: where the committee delivers no opinion, the Commission does not adopt the draft (third subparagraph of Art. 5(4) of Regulation 182/2011). -/
def art16aNoOpinionBars : Bool := true

end EuLaw.Environment.Birds

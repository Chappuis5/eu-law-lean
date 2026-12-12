import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Drug precursors: Regulation (EC) No 273/2004 (intra-Union trade)

Regulation (EC) No 273/2004 of the European Parliament and of the Council of 11 February 2004
on drug precursors, ELI http://data.europa.eu/eli/reg/2004/273/oj.

Version used: consolidated text 02004R0273-20260918. It includes Regulation (EC) No 219/2009
(M1), Regulation (EU) No 1258/2013 (M2, subcategories 2A and 2B, registration of users,
European database), and the Commission Delegated Regulations 2016/1443 (M3), 2018/729 (M4),
2020/1737 (M5, with corrigendum C1 of 5.8.2021), 2022/1518 (M6), 2023/196 (M7), 2024/1331
(M8), 2025/1475 (M9) and 2026/314 (M10). The M-tag mapping was read in the header of the
consolidated text. The texts of 2018/729, 2020/1737, 2022/1518, 2023/196, 2024/1331, 2025/1475
and 2026/314 were read on CELLAR in this run: 2026/314 was published on 28.4.2026, entered
into force on 18.5.2026 and applies from 18 September 2026 (its Art. 3), the date of the
consolidated version; no later amending act is recorded by CELLAR.

## Checked figures and rules
* Art. 1: harmonised intra-Union control and monitoring of scheduled substances.
* Art. 2(a): a scheduled substance is a substance listed in Annex I, including mixtures and
  natural products containing it, except mixtures and natural products compounded so that the
  substance cannot be easily used or extracted by readily applicable or economically viable
  means, and except medicinal products (Directive 2001/83/EC) and veterinary medicinal products
  (Directive 2001/82/EC). Art. 2(d): operator; Art. 2(f), (g): special licence and special
  registration; Art. 2(h): user.
* Art. 3(1): operators placing Category 1 or 2 substances on the market appoint a responsible
  officer. Art. 3(2): operators and users need a licence to possess or place on the market
  Category 1 substances; special licences for pharmacies, dispensaries of veterinary medicine,
  certain public authorities and armed forces. Art. 3(3): a licence holder supplies Category 1
  only to licence holders who signed a customer declaration. Art. 3(4): refusal on reasonable
  doubts. Art. 3(5): licence limited to at most three years, or proof at intervals of at most
  three years; special licences in principle unlimited. Art. 3(6): operators need a registration
  to place Category 2 on the market; users need one to possess subcategory 2A from 1 July 2015.
  Art. 3(6a): a registration holder supplies 2A only to registration holders who signed a
  customer declaration. Art. 3(6c): the fee does not exceed the cost of processing.
* Art. 4(1): customer declaration for every supply of Category 1 or 2, one per substance.
  Art. 4(2): for Category 2, a single declaration for several transactions over at most one
  year, if the customer was supplied at least three times in the preceding 12 months, there is
  no reason to suspect illicit use and the quantities are consistent with usual consumption.
  Art. 4(3): for Category 1 a stamped and dated true copy accompanies the substances.
* Art. 5(1): documentation of Category 1 and 2 transactions, not for holders of special licences
  or special registrations. Art. 5(2), (3): contents. Art. 5(5): kept for at least three years
  from the end of the calendar year of the transaction. Art. 5(6): electronic reproductions.
* Art. 6: Arts. 3, 4 and 5 do not apply to Category 2 transactions whose quantities over one year
  do not exceed Annex II: acetic anhydride 100 l, potassium permanganate 100 kg, anthranilic acid
  and its salts 1 kg, phenylacetic acid and its salts 1 kg, piperidine and its salts 0,5 kg, red
  phosphorus 0,1 kg (added by 2020/1737, applicable from 13 January 2021).
* Art. 7: labels with the Annex I names on Category 1 and 2 substances before supply.
* Art. 8(1): immediate notification of suspicious circumstances, for every scheduled substance;
  Art. 8(4): personal data disclosed only to the competent authorities.
* Art. 15a(5): a delegated act enters into force only if there is no objection within two months
  of notification, extendable by two months.
* Art. 18: entry into force on 18 August 2005.
* Annex I: 41 substances in Category 1, 2 in subcategory 2A, 4 in subcategory 2B, 6 in
  Category 3, with the clauses on stereoisomers (Category 1, not cathine), salts (not salts of
  cathine; in Category 3 not salts of hydrochloric and sulphuric acid) and the esters of BMK and
  PMK glycidic acid (footnotes inserted by 2024/1331).

## Case law (operative parts read on CELLAR in this run)
* Joined Cases C-627/13 and C-2/14 Miguel M. and Others (5 February 2015): a medicinal product
  is not a scheduled substance as such, even if it contains an Annex I substance that can easily
  be extracted (`medicinal_never_scheduled`).
* C-369/13 Gielen and Others (12 February 2015): a substance not listed in Annex I is not a scheduled
  substance even if easily converted into one (`unlisted_not_scheduled`). The substance in that
  case, alpha-phenylacetoacetonitrile (APAAN), is now listed in Category 1 (`apaan_now_listed`).
* C-806/21 (2 February 2023): a person who takes part, in the context of an illegal activity, in
  placing scheduled substances on the market is not an "operator" within Art. 2(d)
  (`illegal_participant_not_operator`).
* C-19/10 Commission v Italy (29 July 2010) concerns only the duty to lay down penalties under
  Art. 12; Art. 12 is not modelled.

## Assumptions
* Art. 2(a): whether a mixture is compounded so that the substance cannot be easily used or
  extracted, and whether a product is a (veterinary) medicinal product, are Boolean inputs. No
  module of the repository defines a medicinal product under Art. 1(2) of Directive 2001/83/EC.
* Art. 3: an operator is taken to place the substance on the market (Art. 2(c) includes storage
  and processing for supply) and a user to possess it; the decision procedure takes the actor.
* Art. 6: the reference year (rolling or calendar) and the aggregation (per operator, customer or
  substance) are not stated; the cumulative quantity of the substance over the relevant year is
  an input. "Do not exceed" is read as "at most". Art. 6 is read as reaching the user
  registration of Art. 3(6) too, since it lifts Art. 3 as a whole. Quantities are in millilitres
  (acetic anhydride) or grams (the others).
* Art. 6 lifts only Arts. 3, 4 and 5: labelling (Art. 7) and notification (Art. 8) remain.
* Art. 3(5): "may either limit ... or oblige" is read as requiring one of the two for an
  ordinary licence: a licence valid for more than three years without proof at intervals of at
  most three years is not lawful. Special licences may be unlimited.
* Art. 18: the decision procedure of Art. 3 does not test the date of entry into force
  (18 August 2005); `inForceOn` and `articleInForceOn` give it separately.
* Art. 5(5): the three years run from 31 December of the year of the transaction, so the
  documentation is kept at least until 31 December of the third following year.
* Art. 8(1): "immediately" has no figure; no deadline is computed.
* Art. 15a(5): the two months run from notification and are counted with `Date.addMonths`; the
  delegated act may enter into force after the last day of the period.
* Annex I: the CN codes inserted by 2026/314 are printed "29 042 000", "29 143 900" and
  "29 147 900" in the OJ; they are written here as 2904 20 00, 2914 39 00 and 2914 79 00. The
  anthranilic acid code is 2922 43 00 as corrected by C1. The `source` field records the last
  M-tag of the entry in the consolidated text, which is the act that last inserted or replaced
  it, not necessarily the act that first listed the substance.
* Listing dates are modelled only for the nine Category 1 substances of 2026/314 (from
  18 September 2026); every other entry is taken as listed throughout.

Pending proposals were not checked against their text; none is modelled.
Not modelled: Art. 2(b), (e), (i); Art. 3(7), (8) (database listing, delegated acts); Art. 4(4);
Art. 5(7); Arts. 9 to 14a, 15, 16 and 17; the Annex III model declarations; Regulation (EC)
No 111/2005 on trade with third countries.
-/

namespace EuLaw.Health.DrugPrecursors

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Dates -/

/-- Art. 18: the Regulation entered into force on 18 August 2005. -/
def entryIntoForceDate : Date := ⟨2005, 8, 18⟩

/-- Art. 3(6), second sentence: users of subcategory 2A need a registration from 1 July 2015. -/
def usersRegistrationFrom : Date := ⟨2015, 7, 1⟩

/-- Art. 18: the Regulation applies on date `d`. -/
def inForceOn (d : Date) : Bool := decide (entryIntoForceDate ≤ d)

/-- Art. 18: publication in the Official Journal (OJ L 47, 18.2.2004, p. 1). -/
def published : Date := ⟨2004, 2, 18⟩

/-- Art. 18: Arts. 9, 14 and 15 entered into force on the day of publication, the other
    articles on 18 August 2005 (article ids as strings, e.g. "15"). -/
def articleInForceOn (article : String) (d : Date) : Bool :=
  if article == "9" || article == "14" || article == "15" then decide (published ≤ d)
  else inForceOn d

/-- Art. 18: the early provisions entered into force before the rest of the Regulation. -/
theorem early_provisions_first : published < entryIntoForceDate := by decide

/-- Art. 3(6), second sentence: the registration duty of users applies on date `d`. -/
def usersRegistrationApplies (d : Date) : Bool := decide (usersRegistrationFrom ≤ d)

/-- Annex I as amended by Delegated Regulation 2026/314: publication in the OJ (28.4.2026). -/
def reg2026_314Published : Date := ⟨2026, 4, 28⟩

/-- Delegated Regulation 2026/314, Art. 3: entry into force on the twentieth day following
    publication. -/
def reg2026_314InForce : Date := ⟨2026, 5, 18⟩

/-- Delegated Regulation 2026/314, Art. 3: the new Annex I entries apply from 18 September 2026. -/
def reg2026_314Applies : Date := ⟨2026, 9, 18⟩

/-- Delegated Regulation 2026/314, Art. 3: the twentieth day after 28 April 2026 is
    18 May 2026 (Art. 297(1) TFEU rule reused from the Official Journal module). -/
theorem reg2026_314_inForce : entryIntoForce reg2026_314Published none = reg2026_314InForce := by
  decide

/-- Delegated Regulation 2026/314, Art. 3: the date of application follows entry into force. -/
theorem reg2026_314_applies_after_inForce : reg2026_314InForce < reg2026_314Applies := by
  decide

/-! ## Annex I: categories -/

/-- Annex I: the categories of scheduled substances; Category 2 has subcategories 2A and 2B
    (inserted by Regulation 1258/2013). -/
inductive Category where
  | cat1
  | cat2A
  | cat2B
  | cat3
  deriving DecidableEq, Repr

/-- Annex I: strictness rank, 0 for Category 1 (the strictest regime, Art. 3(2)) to 3 for
    Category 3. -/
def Category.rank : Category → Nat
  | .cat1 => 0
  | .cat2A => 1
  | .cat2B => 2
  | .cat3 => 3

/-- Annex I: Category 1. -/
def Category.isCat1 : Category → Bool
  | .cat1 => true
  | _ => false

/-- Annex I: Category 2 (subcategory 2A or 2B), the only category with Annex II thresholds
    (Art. 6). -/
def Category.isCat2 : Category → Bool
  | .cat2A => true
  | .cat2B => true
  | _ => false

/-- Arts. 3(1), 4(1), 5(1) and 7: Categories 1 and 2, the categories with trade duties. -/
def Category.isCat1Or2 (c : Category) : Bool := c.isCat1 || c.isCat2

/-! ## Annex II -/

/-- Annex II: the six Category 2 substances, each with a threshold for Art. 6. -/
inductive Cat2Substance where
  | redPhosphorus
  | aceticAnhydride
  | phenylaceticAcid
  | anthranilicAcid
  | piperidine
  | potassiumPermanganate
  deriving DecidableEq, Repr

/-- Annex I: subcategory of each Category 2 substance (2A: red phosphorus, acetic anhydride;
    2B: the others). -/
def Cat2Substance.subcategory : Cat2Substance → Category
  | .redPhosphorus => .cat2A
  | .aceticAnhydride => .cat2A
  | _ => .cat2B

/-- Annex II: threshold over one year, in millilitres for acetic anhydride (100 l) and in grams
    for the others (potassium permanganate 100 kg, anthranilic acid and phenylacetic acid 1 kg,
    piperidine 0,5 kg, red phosphorus 0,1 kg). -/
def Cat2Substance.threshold : Cat2Substance → Nat
  | .aceticAnhydride => 100000
  | .potassiumPermanganate => 100000
  | .anthranilicAcid => 1000
  | .phenylaceticAcid => 1000
  | .piperidine => 500
  | .redPhosphorus => 100

/-- Annex II: acetic anhydride is measured by volume (litres), the others by mass (kg). -/
def Cat2Substance.byVolume : Cat2Substance → Bool
  | .aceticAnhydride => true
  | _ => false

/-- Art. 6: a Category 2 transaction is exempt from Arts. 3, 4 and 5 when the quantities over
    one year do not exceed Annex II. -/
def annexIIExempt (s : Cat2Substance) (annualQty : Nat) : Bool := decide (annualQty ≤ s.threshold)

/-- Art. 6: the exemption is monotone, a smaller annual quantity stays exempt. -/
theorem annexIIExempt_mono (s : Cat2Substance) {q q' : Nat} (h : q' ≤ q)
    (hq : annexIIExempt s q = true) : annexIIExempt s q' = true := by
  simp only [annexIIExempt, decide_eq_true_eq] at *
  omega

/-- Art. 6: the threshold itself is exempt ("do not exceed"), one unit more is not. -/
theorem annexIIExempt_boundary (s : Cat2Substance) :
    annexIIExempt s s.threshold = true ∧ annexIIExempt s (s.threshold + 1) = false := by
  simp [annexIIExempt]

/-! ## Annex I: entries -/

/-- Annex I: one entry of the list of scheduled substances. `saltsCovered` is false for the salts
    excluded in Category 3 (hydrochloric and sulphuric acid); `estersCovered` marks the BMK and
    PMK glycidic acids, whose listed esters are scheduled (footnotes of 2024/1331); `annexII`
    links a Category 2 entry to its Annex II threshold; `source` is the last M-tag of the entry in
    the consolidated text; `appliesFrom` is the listing date where modelled. -/
structure Entry where
  name : String
  cnDesignation : Option String
  cn : String
  cas : Option String
  category : Category
  saltsCovered : Bool := true
  estersCovered : Bool := false
  annexII : Option Cat2Substance := none
  source : String := "B"
  appliesFrom : Option Date := none
  deriving Repr

/-- Annex I, Category 1: entry builder. -/
def c1 (name : String) (desig : Option String) (cn : String) (cas : Option String)
    (source : String := "B") : Entry :=
  { name, cnDesignation := desig, cn, cas, category := .cat1, source }

/-- Annex I, Category 1: entry inserted by Delegated Regulation 2026/314, applicable from
    18 September 2026. -/
def c1New (name : String) (desig : String) (cn : String) (cas : String) : Entry :=
  { name, cnDesignation := some desig, cn, cas := some cas, category := .cat1,
    source := "M10 (2026/314)", appliesFrom := some reg2026_314Applies }

/-- Annex I, Category 1: ephedrine (CN 2939 41 00, CAS 299-42-3). -/
def ephedrine : Entry := c1 "Ephedrine" none "2939 41 00" (some "299-42-3")

/-- Annex I, Category 1: pseudoephedrine (CN 2939 42 00, CAS 90-82-4). -/
def pseudoephedrine : Entry := c1 "Pseudoephedrine" none "2939 42 00" (some "90-82-4")

/-- Annex I, Category 1: norephedrine (CN 2939 44 00 as replaced by M2, CAS 14838-15-4);
    its stereoisomer cathine is excluded. -/
def norephedrine : Entry := c1 "Norephedrine" none "2939 44 00" (some "14838-15-4") "B, CN M2"

/-- Annex I, Category 1: alpha-phenylacetoacetonitrile (APAAN), the substance of C-369/13. -/
def apaan : Entry :=
  c1 "Alpha-phenylacetoacetonitrile (APAAN)" none "2926 40 00" (some "4468-48-8") "M5 (2020/1737)"

/-- Annex I, Category 1: 2-methyl-3-phenyloxirane-2-carboxylic acid (BMK glycidic acid) and its
    ethyl, methyl, propyl, isopropyl, butyl, isobutyl, sec-butyl and tert-butyl esters. -/
def bmkGlycidicAcid : Entry :=
  { c1 "2-methyl-3-phenyloxirane-2-carboxylic acid" (some "(BMK glycidic acid)") "2918 99 90"
      (some "25547-51-7") "M8 (2024/1331)" with estersCovered := true }

/-- Annex I, Category 1: phenyl-2-nitropropene (P2NP), inserted by 2026/314. -/
def phenyl2Nitropropene : Entry :=
  c1New "Phenyl-2-nitropropene" "(2-nitroprop-1-en-1-yl)benzene" "2904 20 00" "705-60-2"

/-- Annex I, subcategory 2A: red phosphorus (CN 2804 70 10 as replaced by M8), inserted by
    2020/1737. -/
def redPhosphorus : Entry :=
  { name := "Red phosphorus", cnDesignation := none, cn := "2804 70 10", cas := some "7723-14-0",
    category := .cat2A, annexII := some .redPhosphorus, source := "M5 (2020/1737), CN M8" }

/-- Annex I, subcategory 2A: acetic anhydride (CN 2915 24 00, CAS 108-24-7). -/
def aceticAnhydride : Entry :=
  { name := "Acetic anhydride", cnDesignation := none, cn := "2915 24 00", cas := some "108-24-7",
    category := .cat2A, annexII := some .aceticAnhydride, source := "M2 (1258/2013)" }

/-- Annex I, subcategory 2B: potassium permanganate (CN 2841 61 00, CAS 7722-64-7). -/
def potassiumPermanganate : Entry :=
  { name := "Potassium permanganate", cnDesignation := none, cn := "2841 61 00",
    cas := some "7722-64-7", category := .cat2B, annexII := some .potassiumPermanganate,
    source := "M2 (1258/2013)" }

/-- Annex I, subcategory 2B: piperidine (CN 2933 32 00, CAS 110-89-4). -/
def piperidine : Entry :=
  { name := "Piperidine", cnDesignation := none, cn := "2933 32 00", cas := some "110-89-4",
    category := .cat2B, annexII := some .piperidine, source := "M2 (1258/2013)" }

/-- Annex I, Category 3: hydrochloric acid (hydrogen chloride); its salts are not scheduled. -/
def hydrochloricAcid : Entry :=
  { name := "Hydrochloric acid", cnDesignation := some "Hydrogen chloride", cn := "2806 10 00",
    cas := some "7647-01-0", category := .cat3, saltsCovered := false }

/-- Annex I, Category 3: acetone (CN 2914 11 00, CAS 67-64-1). -/
def acetone : Entry :=
  { name := "Acetone", cnDesignation := none, cn := "2914 11 00", cas := some "67-64-1",
    category := .cat3 }

/-- Annex I, Category 1, in the order of the consolidated text (41 entries). -/
def annexICategory1 : List Entry :=
  [ phenyl2Nitropropene,
    c1 "1-phenyl-2-propanone" (some "Phenylacetone") "2914 31 00" (some "103-79-7"),
    c1New "3'-methylpropiophenone" "1-(3-methylphenyl)propan-1-one" "2914 39 00" "51772-30-6",
    c1New "4'-methylpropiophenone" "1-(4-methylphenyl)propan-1-one" "2914 39 00" "5337-93-9",
    c1New "3'-chloropropiophenone" "1-(3-chlorophenyl)propan-1-one" "2914 79 00" "34841-35-5",
    c1New "4'-chloropropiophenone" "1-(4-chlorophenyl)propan-1-one" "2914 79 00" "6285-05-8",
    c1New "2-bromo-3'-methylpropiophenone" "2-bromo-1-(3-methylphenyl)propan-1-one" "2914 79 00"
      "1451-83-8",
    c1New "2-bromo-4'-methylpropiophenone" "2-bromo-1-(4-methylphenyl)propan-1-one" "2914 79 00"
      "1451-82-7",
    c1New "2-bromo-3'-chloropropiophenone" "2-bromo-1-(3-chlorophenyl)propan-1-one" "2914 79 00"
      "34911-51-8",
    c1New "2-bromo-4'-chloropropiophenone" "2-bromo-1-(4-chlorophenyl)propan-1-one" "2914 79 00"
      "877-37-2",
    c1 "Diethyl (phenylacetyl) propanedioate (DEPAPD)" none "2918 30 00" (some "20320-59-6")
      "M7 (2023/196)",
    c1 "Methyl alpha-phenylacetoacetate (MAPA)" none "2918 30 00" (some "16648-44-5")
      "M5 (2020/1737)",
    c1 "Ethyl alpha-phenylacetoacetate (EAPA)" none "Ex 2918 30 00" (some "5413-05-8")
      "M6 (2022/1518)",
    bmkGlycidicAcid,
    c1 "N-acetylanthranilic acid" (some "2-acetamidobenzoic acid") "2924 23 00" (some "89-52-1"),
    c1 "Alpha-phenylacetoacetamide (APAA)" none "2924 29 70" (some "4433-77-6") "M5 (2020/1737)",
    apaan,
    c1 "Isosafrol (cis + trans)" none "2932 91 00" (some "120-58-1"),
    c1 "3,4-methylenedioxyphenylpropan-2-one" (some "1-(1,3-Benzodioxol-5-yl)propan-2-one")
      "2932 92 00" (some "4676-39-5"),
    c1 "Piperonal" none "2932 93 00" (some "120-57-0"),
    c1 "Safrole" none "2932 94 00" (some "94-59-7"),
    c1 "Methyl 3-oxo-2-(3,4-methylenedioxyphenyl)butanoate (MAMDPA)"
      (some "Methyl 3-oxo-2-(3,4-methylenedioxyphenyl)butanoate") "Ex 2932 99 00"
      (some "1369021-80-6") "M6 (2022/1518)",
    { c1 "3-(1,3-benzodioxol-5-yl)-2-methyl-oxirane-2-carboxylic acid (PMK glycidic acid)" none
        "2932 99 00" (some "2167189-50-4") "M8 (2024/1331)" with estersCovered := true },
    c1 "Isopropylidene (2-(3,4-methylenedioxyphenyl)acetyl)malonate (IMDPAM)" (some "IMDPAM")
      "2932 99 00" none "M8 (2024/1331)",
    c1 "N-phenyl-1-(2-phenylethyl)piperidin-4-amine"
      (some "4-anilino-N-phenethylpiperidine (ANPP)") "2933 36 00" (some "21409-26-7")
      "M7 (2023/196)",
    c1 "1-(2-phenylethyl)piperidin-4-one" (some "N-phenethyl-4-piperidone (NPP)") "2933 37 00"
      (some "39742-60-4") "M7 (2023/196)",
    c1 "N-phenylpiperidin-4-amine (4-AP)" none "2933 39 99" (some "23056-29-3") "M7 (2023/196)",
    c1 "Tert-butyl 4-anilinopiperidine-1-carboxylate (1-boc-4-AP)" none "2933 39 99"
      (some "125541-22-2") "M7 (2023/196)",
    c1 "N-phenyl-N-(piperidin-4-yl)propanamide (norfentanyl)" none "2933 39 99"
      (some "1609-66-1") "M7 (2023/196)",
    c1 "4-piperidone" (some "Piperidin-4-one") "2933 39 99" (some "41661-47-6") "M9 (2025/1475)",
    c1 "1-boc-4-piperidone" (some "tert-butyl 4-oxopiperidine-1-carboxylate") "2933 39 99"
      (some "79099-07-3") "M9 (2025/1475)",
    ephedrine,
    pseudoephedrine,
    norephedrine,
    c1 "Ergometrine" none "2939 61 00" (some "60-79-7"),
    c1 "Ergotamine" none "2939 62 00" (some "113-15-5"),
    c1 "Lysergic acid" none "2939 63 00" (some "82-58-6"),
    c1 "(1R,2S)-(-)-chloroephedrine" none "2939 79 90" (some "110925-64-9") "M3 (2016/1443), CN M5",
    c1 "(1S,2R)-(+)-chloroephedrine" none "2939 79 90" (some "1384199-95-4")
      "M3 (2016/1443), CN M5",
    c1 "(1S,2S)-(+)-chloropseudoephedrine" none "2939 79 90" (some "73393-61-0")
      "M3 (2016/1443), CN M5",
    c1 "(1R,2R)-(-)-chloropseudoephedrine" none "2939 79 90" (some "771434-80-1")
      "M3 (2016/1443), CN M5" ]

/-- Annex I, Category 2: subcategory 2A (red phosphorus, acetic anhydride) and subcategory 2B
    (phenylacetic acid, anthranilic acid, piperidine, potassium permanganate). -/
def annexICategory2 : List Entry :=
  [ redPhosphorus,
    aceticAnhydride,
    { name := "Phenylacetic acid", cnDesignation := none, cn := "2916 34 00",
      cas := some "103-82-2", category := .cat2B, annexII := some .phenylaceticAcid,
      source := "M2 (1258/2013)" },
    { name := "Anthranilic acid", cnDesignation := none, cn := "2922 43 00",
      cas := some "118-92-3", category := .cat2B, annexII := some .anthranilicAcid,
      source := "M2 (1258/2013), CN M5 and C1" },
    piperidine,
    potassiumPermanganate ]

/-- Annex I, Category 3: hydrochloric acid, sulphuric acid, toluene, ethyl ether, acetone and
    methylethylketone; salts of hydrochloric and sulphuric acid excluded. -/
def annexICategory3 : List Entry :=
  [ hydrochloricAcid,
    { name := "Sulphuric acid", cnDesignation := none, cn := "2807 00 00",
      cas := some "7664-93-9", category := .cat3, saltsCovered := false, source := "B, CN M5" },
    { name := "Toluene", cnDesignation := none, cn := "2902 30 00", cas := some "108-88-3",
      category := .cat3 },
    { name := "Ethyl ether", cnDesignation := some "Diethyl ether", cn := "2909 11 00",
      cas := some "60-29-7", category := .cat3 },
    acetone,
    { name := "Methylethylketone", cnDesignation := some "Butanone", cn := "2914 12 00",
      cas := some "78-93-3", category := .cat3 } ]

/-- Annex I: the list of scheduled substances (53 entries). -/
def annexI : List Entry := annexICategory1 ++ annexICategory2 ++ annexICategory3

/-- Annex I: 41 entries in Category 1, 2 in subcategory 2A, 4 in subcategory 2B and 6 in
    Category 3. -/
theorem annexI_counts :
    (annexI.filter (fun e => e.category == .cat1)).length = 41 ∧
    (annexI.filter (fun e => e.category == .cat2A)).length = 2 ∧
    (annexI.filter (fun e => e.category == .cat2B)).length = 4 ∧
    (annexI.filter (fun e => e.category == .cat3)).length = 6 := by
  decide

/-- Annex I and Annex II: exactly the Category 2 entries have an Annex II threshold, and it
    belongs to the same subcategory. -/
theorem annexII_matches_category2 :
    annexI.all (fun e => e.annexII.isSome == e.category.isCat2 &&
      (match e.annexII with
       | some s => s.subcategory == e.category
       | none => true)) = true := by
  decide

/-- Annex I: the nine entries inserted by Delegated Regulation 2026/314 are the only dated ones. -/
theorem dated_entries_are_2026_314 :
    (annexI.filter (fun e => e.appliesFrom.isSome)).length = 9 := by
  decide

/-! ## Forms covered by an entry -/

/-- Annex I, footnote (6) and (7) of Category 1: the esters of BMK and PMK glycidic acid that are
    scheduled, and any other ester. -/
inductive Ester where
  | ethyl
  | methyl
  | propyl
  | isopropyl
  | butyl
  | isobutyl
  | secButyl
  | tertButyl
  | other
  deriving DecidableEq, Repr

/-- Annex I: the form in which an Annex I substance is present: the substance itself, a
    stereoisomer (`cathine` for (+)-norpseudoephedrine), a salt (`ofCathine` for the salts of
    cathine) or an ester. -/
inductive Form where
  | base
  | stereoisomer (cathine : Bool)
  | salt (ofCathine : Bool)
  | ester (e : Ester)
  deriving DecidableEq, Repr

/-- Annex I: whether an entry covers a form. Category 1 covers stereoisomers not being cathine
    and salts not being salts of cathine; every category covers salts except those of
    hydrochloric and sulphuric acid in Category 3; only BMK and PMK glycidic acid cover their
    listed esters. -/
def Entry.coversForm (e : Entry) : Form → Bool
  | .base => true
  | .stereoisomer cathine => e.category.isCat1 && !cathine
  | .salt ofCathine => e.saltsCovered && !(e.category.isCat1 && ofCathine)
  | .ester x => e.estersCovered && x != .other

/-- Annex I with Delegated Regulation 2026/314: whether the entry is listed on date `d`. -/
def Entry.listedOn (e : Entry) (d : Date) : Bool :=
  match e.appliesFrom with
  | none => true
  | some a => decide (a ≤ d)

/-- Annex I, Category 1: cathine is not scheduled as a stereoisomer of norephedrine. -/
theorem cathine_excluded : norephedrine.coversForm (.stereoisomer true) = false := rfl

/-- Annex I, Category 3: salts of hydrochloric acid are not scheduled. -/
theorem hcl_salts_excluded : hydrochloricAcid.coversForm (.salt false) = false := rfl

/-! ## Art. 2(a): scheduled substances -/

/-- Art. 2(a): a product offered or held: the Annex I substances it contains with their forms,
    whether it is a mixture or natural product (Art. 2(i)), whether the substances can be easily
    used or extracted by readily applicable or economically viable means, and whether it is a
    medicinal product (Directive 2001/83/EC) or veterinary medicinal product (Directive
    2001/82/EC). -/
structure Product where
  contents : List (Entry × Form)
  mixture : Bool
  easilyExtractable : Bool
  medicinal : Bool

/-- Art. 2(a): the product contains an Annex I substance listed on `d` in a covered form,
    optionally of category `c`. -/
def Product.contains (p : Product) (d : Date) (c : Option Category) : Bool :=
  p.contents.any (fun x => x.1.coversForm x.2 && x.1.listedOn d &&
    (match c with
     | some k => x.1.category == k
     | none => true))

/-- Art. 2(a): the product is a scheduled substance on `d`: it contains a listed substance, it is
    not a medicinal or veterinary medicinal product, and, if a mixture or natural product, the
    substance can be easily used or extracted. -/
def Product.scheduledOn (p : Product) (d : Date) : Bool :=
  !p.medicinal && p.contains d none && (!p.mixture || p.easilyExtractable)

/-- Arts. 2(a) and 3: the category that governs a scheduled product, the strictest of the
    categories of the substances it contains. -/
def Product.categoryOn (p : Product) (d : Date) : Option Category :=
  if !p.scheduledOn d then none
  else if p.contains d (some .cat1) then some .cat1
  else if p.contains d (some .cat2A) then some .cat2A
  else if p.contains d (some .cat2B) then some .cat2B
  else if p.contains d (some .cat3) then some .cat3
  else none

/-- Art. 2(a) as interpreted in C-627/13: a medicinal product is never a scheduled substance,
    even if the Annex I substance it contains can easily be extracted. -/
theorem medicinal_never_scheduled (p : Product) (h : p.medicinal = true) (d : Date) :
    p.scheduledOn d = false := by
  simp [Product.scheduledOn, h]

/-- Art. 2(a) as interpreted in C-369/13: a product containing no Annex I substance is not a
    scheduled substance, whatever its convertibility. -/
theorem unlisted_not_scheduled (p : Product) (h : p.contents = []) (d : Date) :
    p.scheduledOn d = false := by
  simp [Product.scheduledOn, Product.contains, h]

/-- Art. 2(a): a mixture from which the substance cannot be easily used or extracted is not a
    scheduled substance. -/
theorem compounded_mixture_not_scheduled (p : Product) (hm : p.mixture = true)
    (he : p.easilyExtractable = false) (d : Date) : p.scheduledOn d = false := by
  simp [Product.scheduledOn, hm, he]

/-- Art. 2(a) and Annex I: APAAN, the substance found unlisted in C-369/13, is now listed in
    Category 1. -/
theorem apaan_now_listed : apaan ∈ annexI ∧ apaan.category = .cat1 := by
  refine ⟨?_, rfl⟩
  simp [annexI, annexICategory1]

/-! ## Art. 2(d): operators and users -/

/-- Art. 2(d) and (h): an operator places scheduled substances on the market; a user possesses
    and uses them otherwise. -/
inductive Actor where
  | operator
  | user
  deriving DecidableEq, Repr

/-- Art. 2(d) as interpreted in C-806/21: a person is an operator if engaged in placing scheduled
    substances on the market, but not when doing so in the context of an illegal activity. -/
def isOperator (engagedInPlacing illegalActivity : Bool) : Bool :=
  engagedInPlacing && !illegalActivity

/-- Art. 2(d) as interpreted in C-806/21: a participant in illegal trade is not an operator. -/
theorem illegal_participant_not_operator (e : Bool) : isOperator e true = false := by
  cases e <;> rfl

/-! ## Art. 3: licence and registration as a decision procedure -/

/-- Art. 3(2) and (6): what an actor needs before acting on a scheduled substance. -/
inductive Requirement where
  | none
  | registration
  | licence
  deriving DecidableEq, Repr

/-- Art. 3: strictness rank of a requirement (none 0, registration 1, licence 2). -/
def Requirement.rank : Requirement → Nat
  | .none => 0
  | .registration => 1
  | .licence => 2

/-- Art. 3(2), (6) and Art. 6: the requirement for category `c`, actor `a`, whether the Art. 6
    exemption (Annex II quantities) holds, and the date `d`.
    * Category 1: licence for operators and users, whatever the quantity (Art. 3(2)).
    * Subcategory 2A: registration for operators (Art. 3(6), first sentence) and, from
      1 July 2015, for users (second sentence), unless exempt under Art. 6.
    * Subcategory 2B: registration for operators unless exempt; nothing for users.
    * Category 3: nothing. -/
def requirement (c : Category) (a : Actor) (exempt : Bool) (d : Date) : Requirement :=
  match c, a with
  | .cat1, _ => .licence
  | .cat2A, .operator => if exempt then .none else .registration
  | .cat2A, .user => if exempt || !usersRegistrationApplies d then .none else .registration
  | .cat2B, .operator => if exempt then .none else .registration
  | .cat2B, .user => .none
  | .cat3, _ => .none

/-- Art. 6 with Annex II: the exemption status of an entry for an annual quantity (never for
    Categories 1 and 3, which have no Annex II threshold). -/
def Entry.exempt (e : Entry) (annualQty : Nat) : Bool :=
  match e.annexII with
  | some s => annexIIExempt s annualQty
  | none => false

/-- Arts. 3 and 6 with Annex I: the requirement for an Annex I entry, an actor, the annual
    quantity and the date; nothing before the entry is listed. -/
def requirementFor (e : Entry) (a : Actor) (annualQty : Nat) (d : Date) : Requirement :=
  if e.listedOn d then requirement e.category a (e.exempt annualQty) d else .none

/-- Art. 3(2): Category 1 always requires a licence, for operators and users, whatever the
    quantity, on every date on which the entry is listed in Annex I (Art. 6 does not reach
    Category 1). -/
theorem category1_requires_licence (e : Entry) (he : e.category = .cat1)
    (d : Date) (hl : e.listedOn d = true) (a : Actor) (annualQty : Nat) :
    requirementFor e a annualQty d = .licence := by
  simp [requirementFor, he, hl, requirement]

/-- Annex I with Delegated Regulation 2026/314: before 18 September 2026 phenyl-2-nitropropene
    requires nothing (counterexample to dropping the listing hypothesis above). -/
theorem p2np_before_listing :
    requirementFor phenyl2Nitropropene .operator 1 ⟨2026, 9, 17⟩ = .none := by
  decide

/-- Art. 3(2): non-vacuity of `category1_requires_licence`, ephedrine is a listed Category 1
    entry of Annex I. -/
theorem ephedrine_witness : ephedrine ∈ annexI ∧ ephedrine.category = .cat1 ∧
    ephedrine.listedOn ⟨2026, 1, 1⟩ = true := by
  refine ⟨?_, rfl, rfl⟩
  simp [annexI, annexICategory1]

/-- Arts. 2(a) and 3(2): every scheduled product containing a listed Category 1 substance in a
    covered form is governed by Category 1, so its operators and users need a licence. -/
theorem product_with_category1_requires_licence (p : Product) (d : Date) (e : Entry) (f : Form)
    (hmem : (e, f) ∈ p.contents) (hc : e.category = .cat1) (hcov : e.coversForm f = true)
    (hl : e.listedOn d = true) (hs : p.scheduledOn d = true) (a : Actor) (exempt : Bool) :
    p.categoryOn d = some .cat1 ∧
      (∀ c, p.categoryOn d = some c → requirement c a exempt d = .licence) := by
  have h1 : p.contains d (some .cat1) = true := by
    simp only [Product.contains, List.any_eq_true]
    exact ⟨(e, f), hmem, by simp [hcov, hl, hc]⟩
  have hcat : p.categoryOn d = some .cat1 := by
    simp [Product.categoryOn, hs, h1]
  refine ⟨hcat, ?_⟩
  intro c hc'
  rw [hcat] at hc'
  cases hc'
  rfl

/-- Art. 3: the requirements are ordered by category, a stricter category never requires less
    (same actor, exemption and date). -/
theorem requirement_antitone (c₁ c₂ : Category) (h : c₁.rank ≤ c₂.rank) (a : Actor)
    (exempt : Bool) (d : Date) :
    (requirement c₂ a exempt d).rank ≤ (requirement c₁ a exempt d).rank := by
  cases hu : usersRegistrationApplies d <;>
  cases c₁ <;> cases c₂ <;> cases a <;> cases exempt <;>
    simp_all [requirement, Category.rank, Requirement.rank]

/-- Art. 3: Category 3 never requires a licence or registration. -/
theorem category3_free (a : Actor) (exempt : Bool) (d : Date) :
    requirement .cat3 a exempt d = .none := rfl

/-- Art. 3(6): a user of subcategory 2B needs nothing, while a user of subcategory 2A needs a
    registration from 1 July 2015 (counterexample to "Category 2 users always register"). -/
theorem cat2_users_differ :
    requirement .cat2B .user false ⟨2026, 1, 1⟩ = .none ∧
    requirement .cat2A .user false ⟨2026, 1, 1⟩ = .registration := by
  decide

/-- Art. 3(6), second sentence: before 1 July 2015 users of subcategory 2A needed nothing. -/
theorem cat2A_user_before_2015 : requirement .cat2A .user false ⟨2015, 6, 30⟩ = .none := by
  decide

/-- Art. 6: below the Annex II threshold no registration is required, above it an operator of
    Category 2 needs one. -/
theorem art6_operator (e : Entry) (s : Cat2Substance) (hs : e.annexII = some s)
    (hc : e.category.isCat2 = true) (q : Nat) (d : Date) (hl : e.listedOn d = true) :
    requirementFor e .operator q d = (if q ≤ s.threshold then .none else .registration) := by
  unfold requirementFor Entry.exempt
  rw [hs, hl]
  cases hcat : e.category <;> simp_all [requirement, annexIIExempt, Category.isCat2]

/-! ## Arts. 3(2) and 5(1): special licences and registrations -/

/-- Art. 3(2) and (6): the holders to whom special licences or registrations may be granted. -/
inductive Holder where
  | pharmacy
  | vetDispensary
  | publicAuthority
  | armedForces
  | other
  deriving DecidableEq, Repr

/-- Art. 3(2) and (6): a special licence or registration may be granted to pharmacies,
    dispensaries of veterinary medicine, certain types of public authorities (`eligibleType`) and
    the armed forces. -/
def specialEligible (h : Holder) (eligibleType : Bool) : Bool :=
  match h with
  | .pharmacy => true
  | .vetDispensary => true
  | .publicAuthority => eligibleType
  | .armedForces => true
  | .other => false

/-! ## Art. 3: supply restrictions, licence terms, fees -/

/-- Arts. 3(3), 3(6a) and 4(1): what the supplier knows about the customer. -/
structure Customer where
  licence : Bool
  registration : Bool
  signedDeclaration : Bool

/-- Art. 3(3) and (6a), with Art. 4(1) and Art. 6: whether a supply to the customer is allowed.
    Category 1 only to licence holders with a signed declaration; 2A only to registration
    holders with a signed declaration; 2B with a declaration; Art. 6 lifts Arts. 3 and 4 for
    exempt Category 2 transactions; Category 3 is free. -/
def maySupply (c : Category) (exempt : Bool) (cust : Customer) : Bool :=
  match c with
  | .cat1 => cust.licence && cust.signedDeclaration
  | .cat2A => exempt || (cust.registration && cust.signedDeclaration)
  | .cat2B => exempt || cust.signedDeclaration
  | .cat3 => true

/-- Art. 3(3): no Category 1 supply to a customer without a licence, even for small
    quantities. -/
theorem cat1_supply_needs_licence (exempt : Bool) (cust : Customer) (h : cust.licence = false) :
    maySupply .cat1 exempt cust = false := by
  simp [maySupply, h]

/-- Art. 3(5): licence terms, a validity limit and an interval for proof that the conditions are
    still met, in months (`none` for unlimited or no proof required). -/
structure LicenceTerms where
  validityMonths : Option Nat
  reviewIntervalMonths : Option Nat

/-- Art. 3(5): a licence is limited to at most three years or subject to proof at intervals of
    at most three years; a special licence may be unlimited. -/
def licenceTermsLawful (special : Bool) (t : LicenceTerms) : Bool :=
  special ||
    (match t.validityMonths with
     | some v => decide (v ≤ 36)
     | none => false) ||
    (match t.reviewIntervalMonths with
     | some r => decide (r ≤ 36)
     | none => false)

/-- Art. 3(4) and (6b): the licence or registration is refused if there are reasonable grounds
    for doubting the suitability and reliability of the applicant or of the officer. -/
def mayGrant (reasonableDoubts : Bool) : Bool := !reasonableDoubts

/-- Art. 3(6c): a fee for the application does not exceed the cost of processing (cents). -/
def feeLawful (fee processingCost : Nat) : Bool := decide (fee ≤ processingCost)

/-! ## Arts. 3 to 8: obligations of an operator supplying a substance -/

/-- Arts. 3 to 8: the obligations of an operator that supplies a scheduled substance. -/
structure Obligations where
  licence : Bool
  registration : Bool
  officer : Bool
  customerDeclaration : Bool
  stampedCopy : Bool
  documentation : Bool
  labelling : Bool
  notifySuspicious : Bool
  deriving DecidableEq, Repr

/-- Art. 6: Arts. 3, 4 and 5 are lifted for Category 2 transactions within Annex II. -/
def art6Applies (c : Category) (exempt : Bool) : Bool := c.isCat2 && exempt

/-- Arts. 3 to 8 for an operator supplying category `c`: licence (Art. 3(2)), registration
    (Art. 3(6)), responsible officer (Art. 3(1)), customer declaration (Art. 4(1)), stamped copy
    for Category 1 (Art. 4(3)), documentation unless special licence or registration
    (Art. 5(1)), labelling (Art. 7) and notification of suspicious circumstances (Art. 8(1)). -/
def supplyObligations (c : Category) (exempt special : Bool) : Obligations :=
  let regulated := c.isCat1Or2 && !art6Applies c exempt
  { licence := c.isCat1
    registration := c.isCat2 && !exempt
    officer := regulated
    customerDeclaration := regulated
    stampedCopy := c.isCat1
    documentation := regulated && !special
    labelling := c.isCat1Or2
    notifySuspicious := true }

/-- Arts. 3 to 8: Category 3 carries only the notification duty of Art. 8. -/
theorem category3_only_notification (exempt special : Bool) :
    supplyObligations .cat3 exempt special =
      ⟨false, false, false, false, false, false, false, true⟩ := by
  cases exempt <;> cases special <;> rfl

/-- Art. 6: within Annex II, labelling (Art. 7) and notification (Art. 8) remain for Category 2,
    while the duties of Arts. 3, 4 and 5 are lifted. -/
theorem art6_keeps_labelling_and_notification (c : Category) (hc : c.isCat2 = true)
    (special : Bool) :
    (supplyObligations c true special).labelling = true ∧
    (supplyObligations c true special).notifySuspicious = true ∧
    (supplyObligations c true special).customerDeclaration = false ∧
    (supplyObligations c true special).documentation = false ∧
    (supplyObligations c true special).registration = false := by
  cases c <;> simp_all [supplyObligations, art6Applies, Category.isCat1Or2, Category.isCat1,
    Category.isCat2]

/-- Art. 6: no quantity lifts the Category 1 duties (licence, officer, declaration, stamped
    copy). -/
theorem category1_never_exempt (exempt special : Bool) :
    (supplyObligations .cat1 exempt special).licence = true ∧
    (supplyObligations .cat1 exempt special).officer = true ∧
    (supplyObligations .cat1 exempt special).customerDeclaration = true ∧
    (supplyObligations .cat1 exempt special).stampedCopy = true := by
  cases exempt <;> cases special <;> decide

/-- Art. 5(1), second sentence: holders of special licences or registrations do not document
    their transactions, the other duties stay. -/
theorem special_holder_no_documentation (c : Category) (exempt : Bool) :
    (supplyObligations c exempt true).documentation = false := by
  simp [supplyObligations]

/-! ## Art. 4: customer declarations -/

/-- Art. 4(2): the facts for a single declaration covering several transactions. -/
structure MultipleDeclaration where
  periodMonths : Nat
  suppliesInPreceding12Months : Nat
  reasonToSuspect : Bool
  quantitiesConsistent : Bool

/-- Art. 4(2): a single declaration for several transactions is allowed for Category 2 only,
    over at most one year, if the customer was supplied at least three times in the preceding
    12 months, there is no reason to suspect illicit use and quantities are consistent with usual
    consumption. -/
def multipleDeclarationAllowed (c : Category) (m : MultipleDeclaration) : Bool :=
  c.isCat2 && decide (m.periodMonths ≤ 12) && decide (3 ≤ m.suppliesInPreceding12Months) &&
    !m.reasonToSuspect && m.quantitiesConsistent

/-- Art. 4(2): Category 1 always needs an individual declaration per transaction. -/
theorem cat1_individual_declaration (m : MultipleDeclaration) :
    multipleDeclarationAllowed .cat1 m = false := rfl

/-- Art. 4(1): a declaration covers one scheduled substance, shows the specific uses and, for a
    legal person, is on headed notepaper. -/
structure Declaration where
  substances : List String
  showsUses : Bool
  legalPerson : Bool
  headedNotepaper : Bool

/-- Art. 4(1): formal validity of a declaration (one substance, uses shown, headed notepaper for
    legal persons). -/
def Declaration.valid (x : Declaration) : Bool :=
  x.substances.length == 1 && x.showsUses && (!x.legalPerson || x.headedNotepaper)

/-! ## Art. 5: documentation -/

/-- Art. 5(2) and (3): what a commercial document identifies. -/
structure Document where
  substanceName : Bool
  quantityAndWeight : Bool
  mixtureDetails : Bool
  isMixture : Bool
  partiesNamesAndAddresses : Bool
  customerDeclaration : Bool

/-- Art. 5(2)(a) to (c) and (3): the documentation identifies the substance, quantity and weight
    (for mixtures also the mixture and the share of the substance) and the parties, and contains
    the customer declaration. -/
def Document.complete (x : Document) : Bool :=
  x.substanceName && x.quantityAndWeight && (!x.isMixture || x.mixtureDetails) &&
    x.partiesNamesAndAddresses && x.customerDeclaration

/-- Art. 5(5): the documentation is kept at least until 31 December of the third year after the
    year of the transaction. -/
def retainUntil (tx : Date) : Date := ⟨tx.year + 3, 12, 31⟩

/-- Art. 5(5): the documentation may be discarded on date `d`. -/
def mayDiscard (tx d : Date) : Bool := decide (retainUntil tx < d)

/-- Helper for Art. 5(5): the end of the retention period is a valid date. -/
theorem retainUntil_valid (tx : Date) : (retainUntil tx).Valid := by
  simp [retainUntil, Date.Valid, daysInMonth]

/-- Art. 5(5): the retention period covers at least three full years after the transaction. -/
theorem retention_covers_three_years {tx : Date} (h : tx.Valid) :
    tx.addMonths 36 ≤ retainUntil tx := by
  show (tx.addMonths 36).toDays ≤ (retainUntil tx).toDays
  apply Date.toDays_le_of_key_le (Date.addMonths_valid h 36) (retainUntil_valid tx)
  obtain ⟨_, h2, h3, _, _⟩ := h
  have := daysInMonth_le ((tx.year * 12 + (tx.month - 1) + 36) / 12)
    ((tx.year * 12 + (tx.month - 1) + 36) % 12 + 1)
  simp only [Date.addMonths, Date.key, retainUntil]
  omega

/-- Art. 5(5): the documentation is kept at least until the transaction date. -/
theorem tx_le_retainUntil {tx : Date} (h : tx.Valid) : tx ≤ retainUntil tx :=
  Nat.le_trans (Date.toDays_le_addMonths h 36) (retention_covers_three_years h)

/-- Art. 5(5): no discarding within three years of the transaction. -/
theorem no_discard_within_three_years {tx d : Date} (h : tx.Valid)
    (hd : d ≤ tx.addMonths 36) : mayDiscard tx d = false := by
  have := retention_covers_three_years h
  simp only [mayDiscard, decide_eq_false_iff_not]
  show ¬ (retainUntil tx).toDays < d.toDays
  have h1 : d.toDays ≤ (tx.addMonths 36).toDays := hd
  have h2 : (tx.addMonths 36).toDays ≤ (retainUntil tx).toDays := this
  omega

/-- Art. 5(6): an electronic reproduction is acceptable if it matches the documentation, is
    readily available, can be made readable without delay and analysed by automated means. -/
def reproductionAcceptable (matchesOriginal available readable analysable : Bool) : Bool :=
  matchesOriginal && available && readable && analysable

/-! ## Arts. 7 and 8 -/

/-- Art. 7: labels affixed before supply show the Annex I names (required for Categories 1
    and 2). -/
def labellingCompliant (c : Category) (affixed showsAnnexIName : Bool) : Bool :=
  !c.isCat1Or2 || (affixed && showsAnnexIName)

/-- Art. 8(1): an operator notifies the competent authorities immediately of circumstances
    suggesting diversion, for any scheduled substance (all categories). -/
def mustNotify (scheduled suspicious : Bool) : Bool := scheduled && suspicious

/-- Art. 8(4): recipients of personal data collected under the Regulation. -/
inductive Recipient where
  | competentAuthority
  | other
  deriving DecidableEq, Repr

/-- Art. 8(4): personal data are disclosed only to the competent authorities. -/
def mayDisclosePersonalData : Recipient → Bool
  | .competentAuthority => true
  | .other => false

/-- Art. 8(1): the duty to notify reaches Category 3 substances too (unlike Arts. 3 to 7). -/
theorem notify_category3 (special exempt : Bool) :
    (supplyObligations .cat3 exempt special).notifySuspicious = true := rfl

/-! ## Art. 15a(5): objection period for delegated acts -/

/-- Art. 15a(5): end of the objection period, two months from notification, extended by two
    months at the initiative of Parliament or Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 15a(5): a delegated act may enter into force on `d` if no objection was expressed and
    either the period has expired or both institutions said they will not object. -/
def delegatedActMayEnterIntoForce (notified d : Date) (extended objection bothWaived : Bool) :
    Bool :=
  !objection && (bothWaived || decide (objectionPeriodEnd notified extended < d))

/-- Art. 15a(5): an objection always blocks entry into force. -/
theorem objection_blocks (n d : Date) (e w : Bool) :
    delegatedActMayEnterIntoForce n d e true w = false := by
  simp [delegatedActMayEnterIntoForce]

/-! ### Art. 14a of 32004R0273: committee procedure -/

/-- Art. 14a(1) of 32004R0273: the Commission is assisted by the Drug Precursors Committee established by Article 30 of Council Regulation (EC) No 111/2005 ( 7 ), a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art14aCommittee : String := "the Drug Precursors Committee established by Article 30 of Council Regulation (EC) No 111/2005 ( 7 )"

/-- Art. 14a(2) of 32004R0273: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art14aExaminationProcedure : Bool := true

/-- Art. 14a(2) of 32004R0273: no provision that a missing opinion bars adoption. -/
def art14aNoOpinionBars : Bool := false

end EuLaw.Health.DrugPrecursors

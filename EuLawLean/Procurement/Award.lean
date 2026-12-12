import EuLawLean.Procurement.TimeLimits

/-!
# Directive 2014/24/EU: award criteria and abnormally low tenders (Arts. 67 to 69)

Source: consolidated text 02014L0024-20260101 (CELLAR, 10 December 2026), unamended.

* Art. 67(1), (2): award on the most economically advantageous tender (MEAT), identified on the
  basis of price or cost (cost-effectiveness, such as life-cycle costing under Art. 68), and
  which may include the best price-quality ratio (qualitative, environmental, social criteria
  linked to the subject-matter). Member States may forbid or restrict price only or cost only.
* Art. 67(5): relative weightings must be specified (possibly as a range), except for price
  alone.
* Art. 30(1) and Art. 31(1): competitive dialogue and innovation partnership: best price-quality
  ratio only.
* Art. 68: life-cycle costing: acquisition, use, maintenance, end of life, and externalities.
* Art. 69: where tenders appear abnormally low, the authority shall require an explanation
  (69(1)); it may reject only where the evidence does not satisfactorily account for the low
  price (69(3)); it shall reject where the tender is abnormally low because it breaches
  Art. 18(2) obligations (environmental, social, labour law); a tender abnormally low because of
  State aid may be rejected on that ground alone only after consultation, if the tenderer cannot
  prove compatibility with Art. 107 TFEU, and the Commission is informed (69(4)).

CJEU: *Lombardini and Mantovani*, C-285/99 and C-286/99 (EU:C:2001:640), and *SAG ELV
Slovensko*, C-599/10 (EU:C:2012:191): no automatic exclusion of abnormally low tenders; the
tenderer must be asked for an explanation. *Lianakis*, C-532/06: selection criteria
(experience) may not be used as award criteria (now nuanced by Art. 67(2)(b) for staff).
*Dimarso*, C-6/15 (EU:C:2016:555): the scoring method need not be disclosed in advance if it
does not alter the criteria or their weighting.

The Directive prescribes no scoring formula and no numerical test of "abnormally low". The
formula here is a common one, stated as an assumption: price score = 1000 x lowest price / price
(rounded down), quality score in points 0 to 1000, total = price weight x price score + (1000 -
price weight) x quality score, weights in per mille. The "abnormally low" trigger is a national
or authority-specific rule; the example rule (a tender more than 20 % below the average of the
other tenders) is a parameter, as used for instance in several national practices.
-/

namespace EuLaw.Procurement.Award

open EuLaw.Procurement.TimeLimits

/-- Art. 67(2): the award method. -/
inductive Method where
  /-- Price only. -/
  | lowestPrice
  /-- Cost only (life-cycle costing, Art. 68). -/
  | lowestCost
  /-- Best price-quality ratio, with the price weight in per mille. -/
  | bestPriceQuality (priceWeight : Nat)
  deriving DecidableEq, Repr

/-- A tender. -/
structure Tender where
  name : String
  /-- Price, net of VAT, in euros (must be positive for the price score). -/
  price : Nat
  /-- Life-cycle cost (Art. 68): acquisition plus use, maintenance, end of life,
      externalities. -/
  lifeCycleCost : Nat := 0
  /-- Quality score in points out of 1000. -/
  quality : Nat := 0
  deriving Repr, DecidableEq

/-- Whether a method may be used: Art. 30(1), 31(1) require the best price-quality ratio, and a
    Member State may forbid price or cost only (Art. 67(2) last subparagraph). -/
def methodAllowed (p : Procedure) (nationalBanOnPriceOnly : Bool) : Method → Bool
  | .bestPriceQuality w => decide (w ≤ 1000)
  | .lowestPrice | .lowestCost =>
    !nationalBanOnPriceOnly && p != .competitiveDialogue && p != .innovationPartnership

/-- The lowest price among the tenders. -/
def lowestPrice : List Tender → Nat
  | [] => 0
  | [t] => t.price
  | t :: ts => min t.price (lowestPrice ts)

/-- Score of a tender under the best price-quality ratio (higher is better); price only and
    cost only compare amounts directly (`atLeastAsGood`) and have no score. -/
def score (m : Method) (lowest : Nat) (t : Tender) : Nat :=
  match m with
  | .lowestPrice => 0
  | .lowestCost => 0
  | .bestPriceQuality w => w * (1000 * lowest / t.price) + (1000 - w) * t.quality

/-- Whether tender `a` ranks at least as well as tender `b`. -/
def atLeastAsGood (m : Method) (lowest : Nat) (a b : Tender) : Bool :=
  match m with
  | .lowestPrice => decide (a.price ≤ b.price)
  | .lowestCost => decide (a.lifeCycleCost ≤ b.lifeCycleCost)
  | .bestPriceQuality _ => decide (score m lowest b ≤ score m lowest a)

/-- The winning tender: the first one that ranks at least as well as every other. -/
def winner (m : Method) (ts : List Tender) : Option Tender :=
  ts.find? (fun a => ts.all (fun b => atLeastAsGood m (lowestPrice ts) a b))

/-! ## Abnormally low tenders (Art. 69) -/

/-- An example trigger: a tender more than `pct` % below the average of the other tenders. -/
def appearsAbnormallyLow (pct : Nat) (others : List Nat) (price : Nat) : Bool :=
  match others with
  | [] => false
  | _ => decide (100 * others.length * price < (100 - pct) * others.foldl (· + ·) 0)

/-- What the authority found after asking for an explanation. -/
structure Explanation where
  /-- The explanation was requested (Art. 69(1)). -/
  requested : Bool
  /-- The evidence satisfactorily accounts for the low price (Art. 69(3)). -/
  satisfactory : Bool
  /-- The tender is abnormally low because it breaches Art. 18(2) obligations. -/
  breachesArt18_2 : Bool := false
  /-- The only reason is State aid, and the tenderer proved its compatibility in time. -/
  stateAidOnly : Bool := false
  aidCompatibilityProved : Bool := false
  deriving Repr

/-- Art. 69: the decision on an abnormally low tender. -/
inductive Decision where
  | mustReject
  | mayReject
  | mustNotReject
  /-- The tender cannot be rejected yet: an explanation must first be requested. -/
  | askFirst
  deriving DecidableEq, Repr

def decision (e : Explanation) : Decision :=
  if !e.requested then .askFirst
  else if e.breachesArt18_2 then .mustReject
  else if e.satisfactory then .mustNotReject
  else if e.stateAidOnly && e.aidCompatibilityProved then .mustNotReject
  else .mayReject

/-! ## Theorems -/

/-- Competitive dialogue is always awarded on the best price-quality ratio (Art. 30(1)). -/
theorem dialogue_bpq_only (ban : Bool) (m : Method)
    (h : methodAllowed .competitiveDialogue ban m = true) :
    ∃ w, m = .bestPriceQuality w := by
  cases m <;> simp [methodAllowed] at h ⊢

/-- *Lombardini*, *SAG ELV*: an abnormally low tender is never rejected without first asking for
    an explanation. -/
theorem no_rejection_without_explanation (e : Explanation) (h : e.requested = false) :
    decision e = .askFirst := by
  simp [decision, h]

/-- A satisfactory explanation protects the tender, unless it breaches Art. 18(2). -/
theorem satisfactory_protects (e : Explanation) (hr : e.requested = true)
    (hs : e.satisfactory = true) (hb : e.breachesArt18_2 = false) :
    decision e = .mustNotReject := by
  simp [decision, hr, hs, hb]

/-- Under the best price-quality ratio, a cheaper tender with no less quality never scores
    less (price score antitone in price). -/
theorem score_cheaper (w lowest : Nat) (a b : Tender) (hp : a.price ≤ b.price)
    (hpos : 0 < a.price) (hq : b.quality ≤ a.quality) :
    score (.bestPriceQuality w) lowest b ≤ score (.bestPriceQuality w) lowest a := by
  simp only [score]
  have h1 : 1000 * lowest / b.price ≤ 1000 * lowest / a.price :=
    Nat.div_le_div_left hp hpos
  exact Nat.add_le_add (Nat.mul_le_mul_left _ h1) (Nat.mul_le_mul_left _ hq)

/-- With full price weight the best price-quality ratio ignores quality: two tenders with the
    same price score the same whatever their quality. -/
theorem bpq_full_price (lowest : Nat) (a b : Tender) (h : a.price = b.price) :
    score (.bestPriceQuality 1000) lowest a = score (.bestPriceQuality 1000) lowest b := by
  simp [score, h]

/-! ## Tests -/

def alpha : Tender := { name := "Alpha", price := 900000, lifeCycleCost := 1500000, quality := 600 }
def beta : Tender := { name := "Beta", price := 1000000, lifeCycleCost := 1300000, quality := 900 }
def gamma : Tender := { name := "Gamma", price := 1100000, lifeCycleCost := 1400000, quality := 950 }
def tenders : List Tender := [alpha, beta, gamma]

-- Price only: Alpha. Life-cycle cost: Beta (cheaper to run).
#guard (winner .lowestPrice tenders).map (·.name) == some "Alpha"
#guard (winner .lowestCost tenders).map (·.name) == some "Beta"
-- 60 % price / 40 % quality: Alpha 600*1000 + 400*600 = 840 000; Beta 600*900 + 400*900 =
-- 900 000; Gamma 600*818 + 400*950 = 870 800. Beta wins.
#guard score (.bestPriceQuality 600) 900000 beta = 900000
#guard (winner (.bestPriceQuality 600) tenders).map (·.name) == some "Beta"
-- 90 % price: Alpha wins again.
#guard (winner (.bestPriceQuality 900) tenders).map (·.name) == some "Alpha"
-- Competitive dialogue: price only is not allowed.
#guard !methodAllowed .competitiveDialogue false .lowestPrice
#guard methodAllowed .openProcedure false .lowestPrice
#guard !methodAllowed .openProcedure true .lowestPrice
-- A EUR 600 000 tender against others at 1 000 000 and 1 100 000 (average 1 050 000): more
-- than 20 % below, explanation required.
#guard appearsAbnormallyLow 20 [1000000, 1100000] 600000
#guard !appearsAbnormallyLow 20 [1000000, 1100000] 900000
#guard decision { requested := false, satisfactory := false } == .askFirst
#guard decision { requested := true, satisfactory := false } == .mayReject
#guard decision { requested := true, satisfactory := true, breachesArt18_2 := true } == .mustReject
def aidCase : Explanation :=
  { requested := true, satisfactory := false, stateAidOnly := true, aidCompatibilityProved := true }
#guard decision aidCase == .mustNotReject
#guard decision { aidCase with aidCompatibilityProved := false } == .mayReject

/-! ### Art. 93 of 32014L0024: entry into force -/

/-- Art. 93 of 32014L0024: publication in the Official Journal on 28 March 2014. -/
def art93Publication : EuLaw.Time.Date := ⟨2014, 3, 28⟩

/-- Art. 93 of 32014L0024: entry into force on the twentieth day following its publication, that is 17 April 2014. -/
def art93EntryIntoForce : EuLaw.Time.Date := ⟨2014, 4, 17⟩

/-- Art. 94 of 32014L0024: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art94Addressees : List String := ["Member States"]

/-! ### Art. 91 of 32014L0024: repeal -/

/-- Art. 91 of 32014L0024: Directive 2004/18/EC is repealed with effect from 18 April 2016. -/
def art91Repealed : String := "Directive 2004/18/EC"

/-- Art. 91 of 32014L0024: the repeal takes effect on 18 April 2016. -/
def art91RepealEffective : EuLaw.Time.Date := ⟨2016, 4, 18⟩

/-- Art. 91 of 32014L0024: references to the repealed act are read as references to this act, in
    accordance with the correlation table in Annex XV. -/
def art91CorrelationAnnex : String := "Annex XV"

end EuLaw.Procurement.Award

import EuLawLean.Time.Calendar
/-!
# VAT Directive 2006/112/EC: common definitions

Council Directive 2006/112/EC of 28 November 2006 on the common system of value added tax
(OJ L 347, 11.12.2006, p. 1), <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02006L0112-20250414>.

Texts used (retrieved from CELLAR on 10 December 2026):
* consolidated version 02006L0112-20250414 (the version in force on 10 December 2026; last
  amendment included: Directive (EU) 2025/516, ViDA, Art. 1, in force 14 April 2025);
* consolidated version 02006L0112-20270101 (adds the ViDA amendments applicable from
  1 January 2027);
* Directive (EU) 2025/516 (ViDA, OJ L, 2025/516, 25.3.2025), for the amendments applicable from
  1 July 2028, 1 July 2029 and 1 July 2030, which are not yet consolidated;
* Directive (EU) 2025/1539 (OJ L, 2025/1539, 25.7.2025: import VAT liability of suppliers and
  deemed suppliers of low-value imports outside IOSS, from 1 July 2028) and Directive
  (EU) 2026/2653 (OJ L, 2026/2653, 1.12.2026: extension of the optional reverse charge,
  Art. 199a, and of the Quick Reaction Mechanism, Art. 199b, to 31 December 2030), both not yet
  consolidated and neither touching the provisions modelled here except as noted.

Amounts are natural numbers of whole euros unless stated otherwise (the IOSS intrinsic value is
in euro cents). Rates are in tenths of a percent (per mille), because Finland's standard rate is
25.5 %.
-/

namespace EuLaw.Tax.VAT

/-- The 27 Member States (Commission country codes; Greece is `EL`). -/
inductive MemberState where
  | AT | BE | BG | CY | CZ | DE | DK | EE | EL | ES | FI | FR | HR | HU
  | IE | IT | LT | LU | LV | MT | NL | PL | PT | RO | SE | SI | SK
  deriving DecidableEq, Repr

/-- All Member States, in the order of the Commission's table. -/
def MemberState.all : List MemberState :=
  [.AT, .BE, .BG, .CY, .CZ, .DE, .DK, .EE, .EL, .ES, .FI, .FR, .HR, .HU,
   .IE, .IT, .LT, .LU, .LV, .MT, .NL, .PL, .PT, .RO, .SE, .SI, .SK]

theorem MemberState.all_length : MemberState.all.length = 27 := rfl

theorem MemberState.mem_all (m : MemberState) : m ∈ MemberState.all := by
  cases m <;> simp [MemberState.all]

/-! ### Art. 413 of 32006L0112: entry into force -/

/-- Art. 413 of 32006L0112: entry into force on 1 January 2007, that is 1 January 2007. -/
def art413EntryIntoForce : EuLaw.Time.Date := ⟨2007, 1, 1⟩

end EuLaw.Tax.VAT

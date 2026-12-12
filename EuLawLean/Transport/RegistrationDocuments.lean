import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.Population2026
import EuLawLean.InternalMarket.VehicleTypeApproval

/-!
# Directive 1999/37/EC: registration documents for vehicles

Source: Council Directive 1999/37/EC of 29 April 1999 on the registration documents for vehicles,
OJ L 138, 1.6.1999, p. 57, ELI <http://data.europa.eu/eli/dir/1999/37/oj>, CELEX 31999L0037.

Version used: the consolidated text 01999L0037-20220324, retrieved from CELLAR, which includes
Commission Directive 2003/127/EC (M1, smart card format and the codes of Annex I), Council
Directives 2006/103/EC (M2) and 2013/22/EU (M3) (accessions), Directive 2014/46/EU (M4: Art. 1,
Art. 2(e) and (f), Art. 3(4) and (5), Art. 3a, Art. 5(2) second subparagraph and 5(3), Arts. 6
and 7, code X) and Directive (EU) 2022/362 (M5: codes V.7 and V.10). CELLAR records no amending
act after that version.

## Checked figures and rules

* Art. 1: the Directive applies to registration documents issued by the Member States; documents
  for temporary registration need not meet its requirements in every respect.
* Art. 2(b) to (f): registration, registration certificate, holder, suspension (a limited period
  after which use may be authorised again without a new registration), cancellation.
* Art. 3(1): a certificate of a single part (Annex I) or of two parts (Annexes I and II).
  Annex I and Annex II, point I: each part in paper or smart card format.
  Annex I, point II.1: paper format not greater than A4 (210 x 297 mm); point II.2: at least two
  of four anti-forgery techniques.
* Art. 3(3): data shown by the harmonised codes. Annex I, point II.5 (mandatory on Part I): A, B,
  C.1, C.4 (where C.2 is not included), D.1 to D.3, E, F.1 (except motorcycles), G, H (if validity
  is not unlimited), I, K (if available), P.1, P.2 (if available), P.3, Q (only motorcycles), S.1,
  S.2 (where appropriate). Point II.6 (optional), sample: C.2, C.3, F.2, F.3, J, L, P.5, R, T,
  V.7, V.9, V.10, W, X. Annex II, point II.5 (mandatory on Part II): A, B, D.1 to D.3, E, K (if
  available); point II.6 (optional): C.2, C.3, J. Annex I, point II.4: distinguishing marks.
* Art. 3(4): electronic record of the mandatory elements of point II.5 of Annex I, of J, V.7 and
  V.9 where available, and of the outcome and validity of periodic roadworthiness tests.
* Art. 3a(1): suspension after notice of a roadworthiness suspension under Art. 9 of Directive
  2014/45/EU, lifted on passing a new test without a new registration; optional permission to
  travel to a test centre. Art. 3a(2): optional transfer request. Art. 3a(3): permanent
  cancellation of an end-of-life vehicle.
* Art. 4: recognition by the other Member States for identification in international traffic and
  for re-registration.
* Art. 5(1): Member States may require the driver to carry Part I. Art. 5(2): Part I in every
  case and Part II if issued; withdrawal; keeping for at least six months; information of the
  issuing State within two months; return if requested within six months of withdrawal;
  exceptional re-registration without Part II after written or electronic confirmation.
  Art. 5(3): recognition of a valid roadworthiness certificate on change of ownership.
* Art. 7(2): delegation for five years from 19 May 2014, report nine months and opposition three
  months before the end, tacit extension. Art. 7(5): two months to object, extendable by two.
* Art. 8(1): transposition by 1 June 2004. Art. 9: mutual assistance, check of the legal status in
  the previous State. Art. 10: entry into force on the day of publication (1 June 1999).

## Case law (operative parts read on CELLAR in this run)

* C-326/17, *RW*, 24 January 2019, point 2: under Art. 4 read with Art. 3(2), the host Member State
  may refuse to recognise a certificate where some mandatory data are missing, the data do not
  match the vehicle and the certificate does not make it possible to identify the vehicle
  (`recognition`, `.mayRefuse`). Point 1: the Directive applies to documents issued on
  registration of vehicles manufactured before 29 April 2009.
* C-150/11, *Commission v Belgium*, 6 September 2012, point 1: systematically requiring a
  certificate of conformity in addition to the registration certificate, and a roadworthiness test
  on change of ownership without taking into account a test carried out in another Member State,
  breaches Art. 4 (`HostPractice`).

## Not modelled

Art. 3(1) second subparagraph (manufacturers filling in technical parts), Art. 3(2) (old vehicles),
Art. 3(5) (access of testing centres), Art. 6 (delegated powers), the smart card specifications of
Annex I and Annex II, point III, and the codes of Annex I not listed above (C.5 to C.8, M, N, O,
P.4, U, V.1 to V.6, V.8). The Directive does not set a list of temporary documents.
Pending proposals were not checked against their text; none is modelled.

## Assumptions

1. Art. 3(4)(a): "where the data are available" qualifies J, V.7 and V.9 only; the mandatory
   elements of point II.5 are always recorded (conditional codes such as K follow II.5 itself).
2. Art. 4 and Art. 1: a document for temporary registration that does not meet the Directive is not
   a certificate whose recognition Art. 4 requires (`.notCovered`).
3. C-326/17: the three findings of point 2 are read as cumulative, as the Court states them;
   outside that situation recognition is required. Art. 4 binds "the other Member States": for
   the issuing State itself recognition is `.notApplicable`.
4. Annex I, point II.5, code C.4: whether C.2 is included is read off the certificate itself.
5. Art. 5(2): "within two months" and "within six months" are computed under Regulation 1182/71
   (`periodEndDate`, with the weekend and holiday extension); the minimum keeping period of six
   months is a plain date (`Date.addMonths`), since it is not a time limit for an act.
6. Art. 7(2): the five years from 19 May 2014 end on 19 May 2019 (`addMonths 60`).
7. Annex I, point II.1: the A4 bound is checked in either orientation.
8. Annex I, point II.4 still lists the United Kingdom; `distinguishingMark` covers the 27 current
   Member States only.
-/

namespace EuLaw.Transport.RegistrationDocuments

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions (MemberState allStates)

/-! ## Dates (Arts. 7, 8 and 10) -/

/-- Art. 10: publication in OJ L 138 of 1 June 1999. -/
def publication : Date := ⟨1999, 6, 1⟩

/-- Art. 10: entry into force on the day of publication. -/
def entryIntoForce : Date := publication

/-- Art. 8(1): transposition deadline, 1 June 2004. -/
def transpositionDeadline : Date := ⟨2004, 6, 1⟩

/-- Art. 7(2): start of the delegation of power, 19 May 2014. -/
def delegationStart : Date := ⟨2014, 5, 19⟩

/-- Art. 7(2): end of the `k`-th five-year period of delegation (k = 0 is the first period),
    assuming tacit extension each time (Assumption 6). -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 7(2): latest date of the Commission report, nine months before the end of the first
    five-year period. -/
def delegationReportDate : Date := ⟨2018, 8, 19⟩

/-- Art. 7(2): latest date for the Parliament or the Council to oppose the first extension,
    three months before the end of the first period. -/
def oppositionDeadline : Date := ⟨2019, 2, 19⟩

/-- Art. 7(2): the report date is nine months, and the opposition date three months, before the
    end of the first period. -/
theorem delegation_dates :
    delegationPeriodEnd 0 = ⟨2019, 5, 19⟩ ∧ delegationReportDate.addMonths 9 = delegationPeriodEnd 0
      ∧ oppositionDeadline.addMonths 3 = delegationPeriodEnd 0 := by decide

/-! ## Month periods (helpers for Arts. 5(2) and 7(5)) -/

/-- Helper for Art. 5(2): the key of a date grows with the number of months added. -/
theorem key_step (i j a b : Nat) (hij : i < j) (ha : a ≤ 31) :
    i / 12 * 10000 + (i % 12 + 1) * 100 + a ≤ j / 12 * 10000 + (j % 12 + 1) * 100 + b := by
  omega

/-- Helper for Art. 5(2): adding more months gives a later or equal key. -/
theorem addMonths_key_le_of_le (d : Date) {m n : Nat} (h : m ≤ n) :
    (d.addMonths m).key ≤ (d.addMonths n).key := by
  rcases Nat.eq_or_lt_of_le h with rfl | hlt
  · exact Nat.le_refl _
  · simp only [Date.addMonths, Date.key]
    exact key_step _ _ _ _ (by omega) (Nat.le_trans (Nat.min_le_right _ _) (daysInMonth_le _ _))

/-- Helper for Art. 5(2): adding more months gives a later or equal day. -/
theorem addMonths_toDays_le_of_le {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    (d.addMonths m).toDays ≤ (d.addMonths n).toDays :=
  Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
    (addMonths_key_le_of_le d h)

/-- Helper for Arts. 5(2) and 7(5): under Regulation 1182/71, a longer period in months ends
    on the same day or later. -/
theorem periodEnd_months_mono (hol : List Date) {d : Date} (hd : d.Valid) {m n : Nat}
    (hm : 1 ≤ m) (h : m ≤ n) : periodEnd hol d (.months m) ≤ periodEnd hol d (.months n) := by
  have hl : (Period.months m).lastDay d ≤ (Period.months n).lastDay d := by
    simp only [Period.lastDay]; exact addMonths_toDays_le_of_le hd h
  have hw := nextWorkingDay_mono hol hl
  have e1 : (Period.months m).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore]; exact decide_eq_true hm
  have e2 : (Period.months n).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore]; exact decide_eq_true (Nat.le_trans hm h)
  simp only [periodEnd, e1, e2, ↓reduceIte]
  rw [Nat.max_def, Nat.max_def]
  split <;> split <;> omega

/-! ## Art. 7(5): objection period -/

/-- Art. 7(5): end of the period for the Parliament or the Council to object to a delegated act,
    two months from notification, four if extended. -/
def objectionPeriodEnd (hol : List Date) (notified : Date) (extended : Bool) : Date :=
  periodEndDate hol notified (.months (if extended then 4 else 2))

/-- Art. 7(5): the extension never shortens the objection period. -/
theorem objection_extension_later (hol : List Date) {d : Date} (hd : d.Valid) :
    objectionPeriodEnd hol d false ≤ objectionPeriodEnd hol d true := by
  show (Date.ofDays _).toDays ≤ (Date.ofDays _).toDays
  rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
  exact periodEnd_months_mono hol hd (by decide) (by decide)

/-! ## Art. 3(1) and Annexes I and II: structure and format -/

/-- Art. 3(1): the certificate consists of a single part (Annex I) or of two parts (Annexes I
    and II). -/
inductive Parts where
  /-- A single part in accordance with Annex I. -/
  | single
  /-- Parts I and II, in accordance with Annexes I and II. -/
  | two
  deriving DecidableEq, Repr

/-- Art. 3(1): the parts of a certificate. -/
inductive Part where
  /-- Part I (Annex I). -/
  | partI
  /-- Part II (Annex II). -/
  | partII
  deriving DecidableEq, Repr

/-- Art. 3(1): the parts issued for each structure. -/
def Parts.issued : Parts → List Part
  | .single => [.partI]
  | .two => [.partI, .partII]

/-- Annex I and Annex II, point I: each part is a paper document or a smart card. -/
inductive Format where
  /-- Chapter II of the Annex. -/
  | paper
  /-- Chapter III of the Annex. -/
  | smartCard
  deriving DecidableEq, Repr

/-- Annex I and Annex II, point II.2: anti-forgery techniques for the paper format. -/
inductive PaperTechnique where
  /-- Graphics. -/
  | graphics
  /-- Watermark. -/
  | watermark
  /-- Fluorescent fibres. -/
  | fluorescentFibres
  /-- Fluorescent imprints. -/
  | fluorescentImprints
  deriving DecidableEq, Repr

/-- Annex I and Annex II, point II.2: at least two of the four techniques (counted once each). -/
def paperSecure (ts : List PaperTechnique) : Bool := ts.eraseDups.length ≥ 2

/-- Annex I and Annex II, point II.1: not greater than A4 (210 x 297 mm), in either orientation
    (Assumption 7). Dimensions in millimetres. -/
def paperSizeOk (widthMm heightMm : Nat) : Bool :=
  (widthMm ≤ 210 && heightMm ≤ 297) || (widthMm ≤ 297 && heightMm ≤ 210)

/-! ## Art. 3(3) and Annexes I and II: harmonised codes (sample) -/

/-- Art. 3(3), Annexes I and II, points II.5 and II.6: a sample of the harmonised codes. -/
inductive Code where
  /-- (A) registration number. -/
  | A
  /-- (B) date of first registration. -/
  | B
  /-- (C.1) holder of the registration certificate. -/
  | C1
  /-- (C.2) owner of the vehicle. -/
  | C2
  /-- (C.3) person using the vehicle by virtue of a right other than ownership. -/
  | C3
  /-- (C.4) whether the holder is the owner, where C.2 is not included. -/
  | C4
  /-- (D.1) make. -/
  | D1
  /-- (D.2) type, variant, version. -/
  | D2
  /-- (D.3) commercial description(s). -/
  | D3
  /-- (E) vehicle identification number. -/
  | E
  /-- (F.1) maximum technically permissible laden mass, except for motorcycles. -/
  | F1
  /-- (F.2) maximum permissible laden mass in service in the Member State of registration. -/
  | F2
  /-- (F.3) maximum permissible laden mass of the whole vehicle in service. -/
  | F3
  /-- (G) mass in service with bodywork. -/
  | G
  /-- (H) period of validity, if not unlimited. -/
  | H
  /-- (I) date of the registration to which the certificate refers. -/
  | I
  /-- (J) vehicle category. -/
  | J
  /-- (K) type-approval number (if available). -/
  | K
  /-- (L) number of axles. -/
  | L
  /-- (P.1) engine capacity in cm3. -/
  | P1
  /-- (P.2) maximum net power in kW (if available). -/
  | P2
  /-- (P.3) type of fuel or power source. -/
  | P3
  /-- (P.5) engine identification number. -/
  | P5
  /-- (Q) power/weight ratio (only motorcycles). -/
  | Q
  /-- (R) colour. -/
  | R
  /-- (S.1) number of seats including the driver's. -/
  | S1
  /-- (S.2) number of standing places (where appropriate). -/
  | S2
  /-- (T) maximum speed. -/
  | T
  /-- (V.7) CO2 emissions. -/
  | V7
  /-- (V.9) environmental category of EC type-approval. -/
  | V9
  /-- (V.10) CO2 emission class of heavy-duty vehicles (Directive 2022/362). -/
  | V10
  /-- (W) fuel tank capacity. -/
  | W
  /-- (X) proof of the roadworthiness test and date of the next one (Directive 2014/46). -/
  | X
  deriving DecidableEq, Repr

/-- Art. 3(3): the codes of the sample, in the order of Annex I. -/
def allCodes : List Code :=
  [.A, .B, .C1, .C2, .C3, .C4, .D1, .D2, .D3, .E, .F1, .F2, .F3, .G, .H, .I, .J, .K, .L, .P1, .P2,
   .P3, .P5, .Q, .R, .S1, .S2, .T, .V7, .V9, .V10, .W, .X]

/-- Art. 3(3): the printed form of each harmonised code. -/
def Code.label : Code → String
  | .A => "A" | .B => "B" | .C1 => "C.1" | .C2 => "C.2" | .C3 => "C.3" | .C4 => "C.4"
  | .D1 => "D.1" | .D2 => "D.2" | .D3 => "D.3" | .E => "E" | .F1 => "F.1" | .F2 => "F.2"
  | .F3 => "F.3" | .G => "G" | .H => "H" | .I => "I" | .J => "J" | .K => "K" | .L => "L"
  | .P1 => "P.1" | .P2 => "P.2" | .P3 => "P.3" | .P5 => "P.5" | .Q => "Q" | .R => "R"
  | .S1 => "S.1" | .S2 => "S.2" | .T => "T" | .V7 => "V.7" | .V9 => "V.9" | .V10 => "V.10"
  | .W => "W" | .X => "X"

/-- Annex I, point II.5: facts about the vehicle on which the mandatory codes depend. -/
structure VehicleContext where
  /-- Codes F.1 and Q: the vehicle is a motorcycle. -/
  motorcycle : Bool := false
  /-- Code H: the validity of the registration is limited. -/
  limitedValidity : Bool := false
  /-- Code K: a type-approval number is available. -/
  typeApprovalNumberAvailable : Bool := true
  /-- Code P.2: the maximum net power is available. -/
  maxNetPowerAvailable : Bool := true
  /-- Code S.2: standing places are appropriate (buses). -/
  standingPlaces : Bool := false
  deriving DecidableEq, Repr

/-- Annex I, point II.5: codes mandatory on Part I (or on a single-part certificate), given
    whether the owner (C.2) is shown (Assumption 4). -/
def requiredPartI (ctx : VehicleContext) (ownerShown : Bool) : Code → Bool
  | .A | .B | .C1 | .D1 | .D2 | .D3 | .E | .G | .I | .P1 | .P3 | .S1 => true
  | .C4 => !ownerShown
  | .F1 => !ctx.motorcycle
  | .H => ctx.limitedValidity
  | .K => ctx.typeApprovalNumberAvailable
  | .P2 => ctx.maxNetPowerAvailable
  | .Q => ctx.motorcycle
  | .S2 => ctx.standingPlaces
  | _ => false

/-- Annex I, point II.6: optional codes of Part I (sample). -/
def optionalPartI : Code → Bool
  | .C2 | .C3 | .F2 | .F3 | .J | .L | .P5 | .R | .T | .V7 | .V9 | .V10 | .W | .X => true
  | _ => false

/-- Annex II, point II.5: codes mandatory on Part II. -/
def requiredPartII (ctx : VehicleContext) : Code → Bool
  | .A | .B | .D1 | .D2 | .D3 | .E => true
  | .K => ctx.typeApprovalNumberAvailable
  | _ => false

/-- Annex II, point II.6: optional codes of Part II. -/
def optionalPartII : Code → Bool
  | .C2 | .C3 | .J => true
  | _ => false

/-- Annex I, points II.5 and II.6: no code of the sample is both mandatory and optional on
    Part I. -/
theorem partI_mandatory_optional_disjoint (ctx : VehicleContext) (o : Bool) (k : Code) :
    !(requiredPartI ctx o k && optionalPartI k) = true := by
  cases k <;> simp [requiredPartI, optionalPartI]

/-- Annexes I and II, point II.5: every datum mandatory on Part II is also mandatory on Part I. -/
theorem partII_subset_partI (ctx : VehicleContext) (o : Bool) (k : Code)
    (h : requiredPartII ctx k = true) : requiredPartI ctx o k = true := by
  cases k <;> simp_all [requiredPartII, requiredPartI]

/-- Annex I, point II.5, codes F.1 and Q: never both mandatory (F.1 excludes motorcycles, Q is only
    for motorcycles), and exactly one of them is. -/
theorem F1_Q_exclusive (ctx : VehicleContext) (o : Bool) :
    (requiredPartI ctx o .F1 != requiredPartI ctx o .Q) = true := by
  cases h : ctx.motorcycle <;> simp [requiredPartI, h]

/-- Annex I, point II.5, code C.4: required exactly when the owner (C.2) is not shown. -/
theorem C4_iff_no_owner (ctx : VehicleContext) (o : Bool) : requiredPartI ctx o .C4 = !o := rfl

/-- Annex I, point II.6, code J: the vehicle category as printed, for the categories of the
    type-approval framework (reusing `VehicleTypeApproval.Category`). -/
def categoryLabel : EuLaw.InternalMarket.VehicleTypeApproval.Category → String
  | .M1 => "M1" | .M2 => "M2" | .M3 => "M3" | .N1 => "N1" | .N2 => "N2" | .N3 => "N3"
  | .O1 => "O1" | .O2 => "O2" | .O3 => "O3" | .O4 => "O4"

/-- Annex I, point II.4: distinguishing mark of the issuing Member State (Assumption 8). -/
def distinguishingMark : MemberState → String
  | .belgium => "B" | .bulgaria => "BG" | .czechia => "CZ" | .denmark => "DK" | .germany => "D"
  | .estonia => "EST" | .greece => "GR" | .spain => "E" | .france => "F" | .croatia => "HR"
  | .ireland => "IRL" | .italy => "I" | .cyprus => "CY" | .latvia => "LV" | .lithuania => "LT"
  | .luxembourg => "L" | .hungary => "H" | .malta => "M" | .netherlands => "NL"
  | .austria => "A" | .poland => "PL" | .portugal => "P" | .romania => "RO"
  | .slovenia => "SLO" | .slovakia => "SK" | .finland => "FIN" | .sweden => "S"

/-! ## Art. 3(1), Art. 1: certificates -/

/-- Art. 3(1) and Art. 1: a registration document issued by a Member State. -/
structure Certificate where
  /-- Art. 4: the issuing Member State. -/
  issuer : MemberState
  /-- Art. 3(1): one or two parts. -/
  parts : Parts
  /-- Annex I, point I: format of Part I. -/
  formatPartI : Format := .paper
  /-- Annex II, point I: format of Part II (if issued). -/
  formatPartII : Format := .paper
  /-- Art. 1, second paragraph: a document for temporary registration. -/
  temporary : Bool := false
  /-- Art. 3(3): codes shown on Part I. -/
  partICodes : List Code
  /-- Art. 3(3): codes shown on Part II (empty for a single-part certificate). -/
  partIICodes : List Code := []
  deriving DecidableEq, Repr

/-- Annex I, point II.5: Part I shows every mandatory code of the sample. -/
def Certificate.partIComplete (ctx : VehicleContext) (c : Certificate) : Bool :=
  allCodes.all fun k => !requiredPartI ctx (decide (Code.C2 ∈ c.partICodes)) k
    || decide (k ∈ c.partICodes)

/-- Annex II, point II.5: Part II shows every mandatory code of the sample. -/
def Certificate.partIIComplete (ctx : VehicleContext) (c : Certificate) : Bool :=
  allCodes.all fun k => !requiredPartII ctx k || decide (k ∈ c.partIICodes)

/-- Arts. 1 and 3: a certificate issued under the Directive: not a temporary document, with the
    mandatory data of Annex I and, if Part II is issued, of Annex II. -/
def Certificate.underDirective (ctx : VehicleContext) (c : Certificate) : Bool :=
  !c.temporary && c.partIComplete ctx && (c.parts == .single || c.partIIComplete ctx)

/-! ## Art. 4: mutual recognition -/

/-- Art. 4 as read in C-326/17, point 2: what the authority of the host Member State has found
    when examining the certificate. -/
structure Findings where
  /-- The data on the certificate match the vehicle. -/
  dataMatchVehicle : Bool := true
  /-- The certificate makes it possible to identify the vehicle. -/
  identifiesVehicle : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4: outcome of the recognition question in a given Member State. -/
inductive Recognition where
  /-- Art. 4 binds the other Member States; the issuer applies its own law. -/
  | notApplicable
  /-- Art. 1, second paragraph: temporary document outside Art. 4 (Assumption 2). -/
  | notCovered
  /-- C-326/17, point 2: the host State is entitled to refuse recognition. -/
  | mayRefuse
  /-- Art. 4: the certificate shall be recognised. -/
  | required
  deriving DecidableEq, Repr

/-- Art. 4, read with C-326/17, point 2 (Assumption 3): recognition of `c` by `host`, for the
    identification of the vehicle in international traffic or its re-registration. -/
def recognition (ctx : VehicleContext) (c : Certificate) (f : Findings) (host : MemberState) :
    Recognition :=
  if host = c.issuer then .notApplicable
  else if c.temporary then .notCovered
  else if !c.partIComplete ctx && !f.dataMatchVehicle && !f.identifiesVehicle then .mayRefuse
  else .required

/-- Art. 4: a certificate issued under the Directive is recognised for re-registration in every
    other Member State, whatever the findings. -/
theorem recognised_in_every_other_state (ctx : VehicleContext) (c : Certificate) (f : Findings)
    (hc : c.underDirective ctx = true) :
    ∀ s ∈ allStates, s ≠ c.issuer → recognition ctx c f s = .required := by
  intro s _ hs
  simp only [Certificate.underDirective, Bool.and_eq_true, Bool.not_eq_true'] at hc
  obtain ⟨⟨ht, hp⟩, _⟩ := hc
  simp [recognition, hs, ht, hp]

/-- Art. 4 and C-326/17, point 2: recognition can be refused only if mandatory data are missing,
    the data do not match and the vehicle cannot be identified. -/
theorem mayRefuse_only_if (ctx : VehicleContext) (c : Certificate) (f : Findings)
    (s : MemberState) (h : recognition ctx c f s = .mayRefuse) :
    c.partIComplete ctx = false ∧ f.dataMatchVehicle = false ∧ f.identifiesVehicle = false := by
  unfold recognition at h
  by_cases h1 : s = c.issuer
  · simp [h1] at h
  · by_cases h2 : c.temporary = true
    · simp [h1, h2] at h
    · cases h3 : c.partIComplete ctx <;> cases h4 : f.dataMatchVehicle <;>
        cases h5 : f.identifiesVehicle <;> simp_all

/-- C-150/11, point 1: practices of a host Member State on re-registration found to breach
    Art. 4. -/
structure HostPractice where
  /-- Systematic requirement of a certificate of conformity in addition to the registration
      certificate. -/
  systematicCertificateOfConformity : Bool := false
  /-- Roadworthiness test on change of ownership ignoring a test carried out in another Member
      State. -/
  retestIgnoringForeignTest : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4 as applied in C-150/11, point 1: neither practice is compatible. -/
def HostPractice.compatibleWithArt4 (p : HostPractice) : Bool :=
  !p.systematicCertificateOfConformity && !p.retestIgnoringForeignTest

/-! ## Art. 5(2): re-registration flow -/

/-- Art. 5(2): an application to re-register in `host` a vehicle registered in another Member
    State. -/
structure Application where
  /-- The previous registration certificate. -/
  certificate : Certificate
  /-- The Member State where re-registration is sought. -/
  host : MemberState
  /-- Part I was submitted. -/
  partISubmitted : Bool
  /-- Part II was submitted. -/
  partIISubmitted : Bool := false
  /-- Art. 5(2), second subparagraph: the authority considers the case exceptional. -/
  exceptionalCase : Bool := false
  /-- Art. 5(2), second subparagraph: written or electronic confirmation from the previous State
      that the applicant is entitled to re-register the vehicle. -/
  previousStateConfirmation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(2): stage reached by an application. -/
inductive Decision where
  /-- Not a re-registration from another Member State. -/
  | notCrossBorder
  /-- Art. 1: temporary document outside the Directive. -/
  | notCovered
  /-- C-326/17, point 2: the host may refuse to recognise the certificate. -/
  | recognitionMayBeRefused
  /-- Art. 5(2): Part I is required in every case. -/
  | partIMissing
  /-- Art. 5(2): Part II was issued and must be submitted. -/
  | partIIMissing
  /-- Art. 5(2), second subparagraph: the authority may re-register in this exceptional case. -/
  | exceptionalDiscretion
  /-- Art. 5(2): all parts submitted; the authority withdraws them. -/
  | documentsComplete
  deriving DecidableEq, Repr

/-- Art. 5(2), read with Art. 4: the decision on the documents of an application. -/
def decideApplication (ctx : VehicleContext) (f : Findings) (a : Application) : Decision :=
  match recognition ctx a.certificate f a.host with
  | .notApplicable => .notCrossBorder
  | .notCovered => .notCovered
  | .mayRefuse => .recognitionMayBeRefused
  | .required =>
    if !a.partISubmitted then .partIMissing
    else if a.certificate.parts = .two && !a.partIISubmitted then
      if a.exceptionalCase && a.previousStateConfirmation then .exceptionalDiscretion
      else .partIIMissing
    else .documentsComplete

/-- Art. 5(2): Part I is required "in every case": no re-registration without it. -/
theorem partI_required_in_every_case (ctx : VehicleContext) (f : Findings) (a : Application)
    (h : decideApplication ctx f a = .documentsComplete ∨
      decideApplication ctx f a = .exceptionalDiscretion) : a.partISubmitted = true := by
  unfold decideApplication at h
  cases hr : recognition ctx a.certificate f a.host <;> simp only [hr] at h <;>
    try (rcases h with h | h <;> cases h)
  cases hp : a.partISubmitted
  · simp [hp] at h
  · rfl

/-- Art. 5(2), second subparagraph: without the confirmation of the previous State, a missing
    Part II is never cured. -/
theorem no_confirmation_no_exception (ctx : VehicleContext) (f : Findings) (a : Application)
    (h2 : a.certificate.parts = .two) (hII : a.partIISubmitted = false)
    (hc : a.previousStateConfirmation = false) :
    decideApplication ctx f a ≠ .documentsComplete ∧
      decideApplication ctx f a ≠ .exceptionalDiscretion := by
  unfold decideApplication
  cases hr : recognition ctx a.certificate f a.host <;> simp [h2, hII, hc]
  cases a.partISubmitted <;> simp

/-- Art. 5(2): the time limits and duties after withdrawal. -/
structure WithdrawalDuties where
  /-- The parts withdrawn. -/
  withdrawn : List Part
  /-- Kept at least until this date. -/
  keepAtLeastUntil : Date
  /-- The Member State to inform (the one which delivered the certificate). -/
  inform : MemberState
  /-- Latest day to inform it. -/
  informBy : Date
  /-- Last day on which that State may request the return of the certificate. -/
  returnRequestBy : Date
  deriving DecidableEq, Repr

/-- Art. 5(2): end of the two months to inform the issuing State (Assumption 5). -/
def informDeadline (hol : List Date) (withdrawal : Date) : Date :=
  periodEndDate hol withdrawal (.months 2)

/-- Art. 5(2): end of the six months within which the issuing State may request the return. -/
def returnRequestDeadline (hol : List Date) (withdrawal : Date) : Date :=
  periodEndDate hol withdrawal (.months 6)

/-- Art. 5(2): end of the minimum keeping period of six months (Assumption 5). -/
def minimumKeepingEnd (withdrawal : Date) : Date := withdrawal.addMonths 6

/-- Art. 5(2): the parts withdrawn, Part I always and Part II if submitted. -/
def withdrawnParts (a : Application) : List Part :=
  if a.partIISubmitted then [.partI, .partII] else [.partI]

/-- Art. 5(2): the duties after withdrawal on `withdrawal`. -/
def duties (hol : List Date) (a : Application) (withdrawal : Date) : WithdrawalDuties :=
  { withdrawn := withdrawnParts a, keepAtLeastUntil := minimumKeepingEnd withdrawal,
    inform := a.certificate.issuer, informBy := informDeadline hol withdrawal,
    returnRequestBy := returnRequestDeadline hol withdrawal }

/-- Art. 5(2): the information is due no earlier than the withdrawal. -/
theorem withdrawal_le_informDeadline (hol : List Date) {w : Date} (hw : w.Valid) :
    w ≤ informDeadline hol w := by
  show w.toDays ≤ (Date.ofDays _).toDays
  rw [(Date.ofDays_spec _).2]
  exact Nat.le_trans (Date.toDays_le_addMonths hw 2) (lastDay_le_periodEnd hol w (.months 2))

/-- Art. 5(2): the two-month information deadline falls on a working day (Reg. 1182/71). -/
theorem informDeadline_isWorking (hol : List Date) (w : Date) :
    isWorkingDay hol (informDeadline hol w).toDays = true := by
  unfold informDeadline periodEndDate
  rw [(Date.ofDays_spec _).2]
  exact periodEnd_isWorking hol w _

/-- Art. 5(2): the issuing State is informed no later than the end of its window to request the
    return of the certificate. -/
theorem informDeadline_le_returnRequestDeadline (hol : List Date) {w : Date} (hw : w.Valid) :
    informDeadline hol w ≤ returnRequestDeadline hol w := by
  show (Date.ofDays _).toDays ≤ (Date.ofDays _).toDays
  rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
  exact periodEnd_months_mono hol hw (by decide) (by decide)

/-- Art. 5(2) and Art. 9: the Member State to inform and to consult is the issuer of the
    previous certificate; for a re-registration it differs from the host. -/
theorem inform_other_state (hol : List Date) (ctx : VehicleContext) (f : Findings)
    (a : Application) (w : Date) (h : decideApplication ctx f a = .documentsComplete) :
    (duties hol a w).inform ≠ a.host := by
  unfold decideApplication recognition at h
  intro he
  simp only [duties] at he
  simp [he] at h

/-- Art. 5(1): Member States may require the driver to carry Part I; `nationalRule` is that
    option. -/
def mustCarryPartI (nationalRule : Bool) : Bool := nationalRule

/-- Art. 5(3): on change of ownership, a valid proof of periodic roadworthiness test is in
    principle recognised, without prejudice to Arts. 5(4) and 8(3) of Directive 2014/45/EU
    (`exceptionUnder2014_45`). -/
def roadworthinessRecognised (validProof exceptionUnder2014_45 : Bool) : Bool :=
  validProof && !exceptionUnder2014_45

/-! ## Arts. 2(e), 2(f) and 3a: suspension and cancellation -/

/-- Art. 2(b), (e), (f): the status of a registration. -/
inductive Status where
  /-- Registered and authorised in road traffic. -/
  | registered
  /-- Art. 2(e): suspended. -/
  | suspended
  /-- Art. 2(f): cancelled. -/
  | cancelled
  deriving DecidableEq, Repr

/-- Art. 3a: events notified to the competent authority. -/
inductive Event where
  /-- Art. 3a(1): notice of a suspension under Art. 9 of Directive 2014/45/EU. -/
  | roadworthinessSuspension
  /-- Art. 3a(1): the vehicle passed a new roadworthiness test. -/
  | passedTest
  /-- Art. 3a(3): the vehicle was treated as an end-of-life vehicle (Directive 2000/53/EC). -/
  | endOfLife
  deriving DecidableEq, Repr

/-- Art. 3a(1) and (3): effect of an event on the status. -/
def step : Status → Event → Status
  | .cancelled, _ => .cancelled
  | _, .endOfLife => .cancelled
  | .registered, .roadworthinessSuspension => .suspended
  | .suspended, .passedTest => .registered
  | s, _ => s

/-- Art. 3a: the status after a sequence of events. -/
def run (s : Status) (es : List Event) : Status := es.foldl step s

/-- Art. 2(e) and Art. 3a(1): authorised in road traffic only when registered and not
    suspended. -/
def authorisedInTraffic (s : Status) : Bool := s == .registered

/-- Art. 3a(1), third subparagraph: a suspended vehicle may travel between repair place and test
    centre if the Member State grants permission (`permit`). -/
def mayTravelToTest (s : Status) (permit : Bool) : Bool := s == .suspended && permit

/-- Art. 3a(2): Member States may allow the holder to request transfer of the registration to the
    new owner; `nationalOption` is that choice. -/
def transferRequestAvailable (nationalOption : Bool) : Bool := nationalOption

/-- Art. 3a(1) and Art. 2(e): passing the new test lifts the suspension, with no new registration
    (the status returns to `registered`). -/
theorem passedTest_lifts_suspension : step .suspended .passedTest = .registered := rfl

/-- Art. 3a(3): cancellation is permanent. -/
theorem cancelled_permanent (es : List Event) : run .cancelled es = .cancelled := by
  induction es with
  | nil => rfl
  | cons e es ih => simp only [run, List.foldl] at ih ⊢; cases e <;> exact ih

/-- Art. 3a(3): an end-of-life notice cancels the registration from any status. -/
theorem endOfLife_cancels (s : Status) : step s .endOfLife = .cancelled := by
  cases s <;> rfl

/-- Art. 3a(1): a suspended vehicle is not authorised in road traffic. -/
theorem suspended_not_authorised : authorisedInTraffic .suspended = false := rfl

/-! ## Art. 3(4): electronic register -/

/-- Art. 3(4)(a): codes to be recorded electronically; `available` tells whether the data of J,
    V.7 and V.9 are available (Assumption 1). -/
def recordRequired (ctx : VehicleContext) (ownerShown : Bool) (available : Code → Bool)
    (k : Code) : Bool :=
  requiredPartI ctx ownerShown k || ((k == .J || k == .V7 || k == .V9) && available k)

/-- Art. 3(4): the electronic record of a vehicle. -/
structure ElectronicRecord where
  /-- Art. 3(4)(a), (b): codes recorded. -/
  codes : List Code
  /-- Art. 3(4)(c): outcome of the last periodic roadworthiness test (true if passed). -/
  lastTestPassed : Option Bool := none
  /-- Art. 3(4)(c): validity of the roadworthiness certificate. -/
  testValidUntil : Option Date := none
  /-- Art. 3a: status (suspension and cancellation are recorded). -/
  status : Status := .registered
  deriving DecidableEq, Repr

/-- Art. 3(4): the record is complete; the roadworthiness data are due once a periodic test has
    been carried out (`tested`). -/
def ElectronicRecord.complete (ctx : VehicleContext) (ownerShown : Bool) (available : Code → Bool)
    (tested : Bool) (r : ElectronicRecord) : Bool :=
  allCodes.all (fun k => !recordRequired ctx ownerShown available k || decide (k ∈ r.codes))
    && (!tested || (r.lastTestPassed.isSome && r.testValidUntil.isSome))

/-- Art. 3(4)(a): every mandatory element of Part I is recorded electronically. -/
theorem mandatory_recorded (ctx : VehicleContext) (o : Bool) (av : Code → Bool) (k : Code)
    (h : requiredPartI ctx o k = true) : recordRequired ctx o av k = true := by
  simp [recordRequired, h]

/-! ## Art. 9: mutual assistance -/

/-- Art. 9: the Member State whose register may be consulted before registration, namely the one
    where the vehicle was previously registered, if it differs from the registering State. -/
def stateToConsult (previous registering : MemberState) : Option MemberState :=
  if previous = registering then none else some previous

/-- Art. 11 of 31999L0037: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art11Addressees : List String := ["Member States"]

end EuLaw.Transport.RegistrationDocuments

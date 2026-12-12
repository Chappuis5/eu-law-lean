import EuLawLean.Social.SicknessBenefits

/-!
# Tests: sickness and long-term care benefits of insured persons (Regulation (EC) No 883/2004)

Arts. 17 to 21 and 31 to 35. Concrete cases checked at build time. Amounts are illustrative
amounts in euros and delays are illustrative numbers of days, not actual national figures.
Which Member States use fixed amounts, which benefits are on the lists of the Administrative
Commission and which benefits are in Annex XII are illustrative inputs, not statements about
those lists.
-/

namespace EuLaw.Social.SicknessBenefitsTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.SicknessBenefits

def dec2026 : Date := ⟨2026, 12, 12⟩

/-! ## Arts. 17 and 18(1): a frontier worker insured in Luxembourg who resides in France -/

def frontier : Case := { date := dec2026, competent := .LU, residence := .FR, place := .FR }

-- Art. 17: benefits in kind in France, by the French institution under French legislation, at
-- the expense of the Luxembourg institution, which reimburses France (Art. 35(1)).
#guard benefitsInKind frontier == some ⟨.art17, .FR, .FR, .LU⟩
#guard (benefitsInKind frontier).map (·.reimbursed) == some true
-- Art. 18(1): in Luxembourg, by the Luxembourg institution at its own expense; also for planned
-- treatment, without authorisation.
#guard benefitsInKind { frontier with place := .LU } == some ⟨.art18, .LU, .LU, .LU⟩
#guard benefitsInKind { frontier with place := .LU, purpose := .treatment }
  == some ⟨.art18, .LU, .LU, .LU⟩
#guard (benefitsInKind { frontier with place := .LU }).map (·.reimbursed) == some false
-- Residence in the competent State: national law alone.
#guard benefitsInKind { frontier with residence := .LU, place := .LU }
  == some ⟨.national, .LU, .LU, .LU⟩

/-! ## Art. 18(2) and Annex III: family of a frontier worker -/

-- A frontier worker works in Sweden and lives in Finland with his family. A member of the family
-- goes to Sweden for planned treatment.
def swedishFamily (d : Date) : Case :=
  { date := d, role := .familyMember, competent := .SE, residence := .FI, place := .SE,
    purpose := .treatment, frontierFamilySameResidence := true }

-- Until 31 October 2026 Sweden is in Annex III: only the conditions of Art. 19(1) apply, so
-- planned treatment needs an authorisation under Art. 20.
#guard annexIII .SE ⟨2026, 10, 1⟩
#guard benefitsInKind (swedishFamily ⟨2026, 10, 1⟩) == none
#guard benefitsInKind { swedishFamily ⟨2026, 10, 1⟩ with authorised := true }
  == some ⟨.art20, .SE, .SE, .SE⟩
-- Benefits that become necessary during the stay are provided (Art. 19(1)).
#guard benefitsInKind { swedishFamily ⟨2026, 10, 1⟩ with purpose := .stay }
  == some ⟨.art19, .SE, .SE, .SE⟩
-- From 1 November 2026 Regulation (EU) 2026/2359 removed Sweden from Annex III: Art. 18(1).
#guard !annexIII .SE dec2026
#guard benefitsInKind (swedishFamily dec2026) == some ⟨.art18, .SE, .SE, .SE⟩
-- Denmark is still listed.
#guard annexIII .DK dec2026
#guard benefitsInKind { swedishFamily dec2026 with competent := .DK, place := .DK } == none
-- A member of the family who does not reside in the same State as the frontier worker is never
-- restricted.
#guard benefitsInKind { swedishFamily ⟨2026, 10, 1⟩ with frontierFamilySameResidence := false }
  == some ⟨.art18, .SE, .SE, .SE⟩
-- The frontier worker himself is not restricted.
#guard benefitsInKind { swedishFamily ⟨2026, 10, 1⟩ with role := .insured }
  == some ⟨.art18, .SE, .SE, .SE⟩

/-! ## Art. 19: a holiday in Spain of a person insured and residing in France -/

def holiday : Case := { date := dec2026, competent := .FR, residence := .FR, place := .ES }

-- Necessary on medical grounds: the Spanish institution provides the benefits under Spanish
-- legislation, on behalf of the French institution.
#guard benefitsInKind holiday == some ⟨.art19, .ES, .ES, .FR⟩
#guard benefitsInKind { holiday with medicalGrounds := false } == none
-- Art. 19(2): a benefit on the list requiring a prior agreement (for instance dialysis, as an
-- illustration) is provided only with that agreement.
#guard benefitsInKind { holiday with priorAgreementListed := true } == none
#guard benefitsInKind { holiday with priorAgreementListed := true, priorAgreement := true }
  == some ⟨.art19, .ES, .ES, .FR⟩

/-! ## Art. 20: planned treatment in Germany of a person insured and residing in Belgium -/

def surgery : Case :=
  { date := dec2026, competent := .BE, residence := .BE, place := .DE, purpose := .treatment }

-- Without authorisation, no right under the Regulation, even if the treatment is medically
-- necessary (C-777/18 WO).
#guard benefitsInKind surgery == none
#guard benefitsInKind { surgery with authorised := true } == some ⟨.art20, .DE, .DE, .BE⟩

-- Art. 20(3) and (4): a member of the family residing in Spain, the insured person residing and
-- insured in France, authorised treatment in Portugal. Spain is assumed, as an illustration, to
-- have opted for fixed amounts: the Spanish institution bears the cost.
def familyInSpain : Case :=
  { date := dec2026, role := .familyMember, competent := .FR, residence := .ES, place := .PT,
    purpose := .treatment, authorised := true, insuredResidence := .FR, fixedAmounts := true }

#guard benefitsInKind familyInSpain == some ⟨.art20, .PT, .PT, .ES⟩
#guard benefitsInKind { familyInSpain with fixedAmounts := false }
  == some ⟨.art20, .PT, .PT, .FR⟩
-- Art. 20(4) needs residence in a State other than that of the insured person.
#guard benefitsInKind { familyInSpain with insuredResidence := .ES }
  == some ⟨.art20, .PT, .PT, .FR⟩

/-! ## Art. 32(2): the cost of benefits in the State of residence of the family -/

-- The family resides in Denmark, the insured person is insured in Germany. As an illustration,
-- Denmark is taken to make benefits in kind subject to no condition of insurance or activity,
-- and the spouse works there (inputs, not statements about Danish law).
#guard residenceStateBears true true
#guard !residenceStateBears true false
def familyInDenmark : Case :=
  { date := dec2026, role := .familyMember, competent := .DE, residence := .DK, place := .DK }

#guard benefitsInKind familyInDenmark == some ⟨.art17, .DK, .DK, .DE⟩
#guard benefitsInKind { familyInDenmark with residenceStateBears := residenceStateBears true true }
  == some ⟨.art17, .DK, .DK, .DK⟩

/-! ## Long-term care: versions and Art. 19(1) -/

-- A person insured and residing in Germany stays in Austria and needs long-term care, without a
-- medical ground.
def careStay (d a : Date) : Case :=
  { date := d, application := a, branch := .longTermCare, competent := .DE, residence := .DE,
    place := .AT, medicalGrounds := false, longTermCareNeed := true }

#guard chapterVersion .sickness dec2026 dec2026 == .current
#guard chapterVersion .sickness ⟨2028, 11, 2⟩ ⟨2028, 11, 2⟩ == .reformed
-- On 12 December 2026 the former Art. 19(1) applies: no right without a medical ground.
#guard benefitsInKind (careStay dec2026 dec2026) == none
-- From 2 November 2028, the new Art. 19(1) covers the need for long-term care.
#guard benefitsInKind (careStay ⟨2028, 12, 1⟩ ⟨2028, 12, 1⟩)
  == some ⟨.art19, .AT, .AT, .DE⟩
-- Art. 87b(5): applied for on 1 June 2028, the former version continues to apply.
#guard chapterVersion .longTermCare ⟨2028, 12, 1⟩ ⟨2028, 6, 1⟩ == .current
#guard benefitsInKind (careStay ⟨2028, 12, 1⟩ ⟨2028, 6, 1⟩) == none
-- From 2028, travel to receive long-term care benefits in kind is outside Art. 20(1): no
-- authorisation, the conditions of Art. 19(1) apply (assumption).
#guard benefitsInKind { careStay ⟨2028, 12, 1⟩ ⟨2028, 12, 1⟩ with purpose := .treatment }
  == some ⟨.art19, .AT, .AT, .DE⟩
#guard benefitsInKind { careStay dec2026 dec2026 with purpose := .treatment } == none

/-! ## Art. 20(2): when the authorisation must be granted -/

-- A hip replacement in the basket of the State of residence; medically justifiable limit of
-- 60 days; one hospital can operate in 120 days, one lacks the supplies, one in 90 days.
def hip : Request :=
  { inBasket := true, limitDays := 60, establishments := [some 120, none, some 90] }

#guard !availableInTime hip
#guard mustGrant hip
#guard granted hip false
-- A fourth hospital able to operate in 45 days removes the right (C-268/13 Petru: all
-- establishments count).
#guard !mustGrant { hip with establishments := some 45 :: hip.establishments }
-- Not in the basket of the State of residence: no right to the authorisation, however long the
-- wait; the institution may still grant it.
#guard !mustGrant { hip with inBasket := false }
#guard granted { hip with inBasket := false } true
-- Only lack of supplies everywhere (C-268/13 Petru).
#guard mustGrant { hip with establishments := [none, none] }
-- C-243/19: effective treatment available in time but contrary to the person's beliefs: no
-- obligation to authorise under Art. 20(2).
#guard !mustGrant { hip with establishments := [some 30], contraryToBeliefs := true }
-- C-777/18 WO: prevented from applying for health reasons, conditions met: reimbursed.
#guard reimbursedWithoutAuthorisation { hip with preventedFromApplying := true }
#guard !reimbursedWithoutAuthorisation hip
#guard !reimbursedWithoutAuthorisation
  { hip with preventedFromApplying := true, establishments := [some 30] }

/-! ## Reimbursement after a refusal held unfounded -/

-- The State of stay would have borne 8000, the competent State would have covered 12000 at
-- home, 10000 invoiced: 8000 under the Regulation plus 2000 under the Treaty.
#guard regulationAmount 8000 == 8000
#guard complementaryAmount 8000 12000 10000 == 2000
#guard reimbursementAfterRefusal 8000 12000 10000 == 10000
-- Cover at home lower than the amount of the State of stay: no complement.
#guard reimbursementAfterRefusal 8000 6000 10000 == 8000

/-! ## Art. 21: cash benefits -/

-- Sickness cash benefits of the frontier worker insured in Luxembourg and residing in France.
#guard cashBenefits .LU .FR false == ⟨.LU, .LU, .LU⟩
-- By agreement, paid by the French institution, still under Luxembourg law and at its expense.
#guard cashBenefits .LU .FR true == ⟨.FR, .LU, .LU⟩

-- Reference period of 12 months: 6 months in Germany (competent) at 3000, 4000 and 3500, and
-- months in France at 5000 which do not count.
def incomes : List IncomePeriod :=
  [⟨.FR, 1, 5000⟩, ⟨.FR, 2, 5000⟩, ⟨.DE, 7, 3000⟩, ⟨.DE, 8, 4000⟩, ⟨.DE, 9, 3500⟩,
   ⟨.DE, 14, 9000⟩]

-- (3000 + 4000 + 3500) / 3 = 3500, rounded down; month 14 is outside the reference period.
#guard averageBasis .DE 1 12 incomes == some 3500
-- Art. 21(4): a reference period made only of French periods gives no German average.
#guard averageBasis .DE 1 2 incomes == none

/-! ## Art. 31: pensioners who work -/

#guard sectionFor true true == .insuredPersons
#guard sectionFor true false == .pensioners
#guard sectionFor false false == .insuredPersons

/-! ## Art. 32: priority of rights -/

-- Art. 32(1): an independent right in Denmark (State of residence), taken as an illustration to
-- rest on residence alone, gives way to a derivative right from a spouse working in Germany.
#guard art32_1 .DK ⟨.DK, .residence⟩ ⟨.DE, .activity⟩ == ⟨.DE, .activity⟩
-- An independent right based on the person's own activity prevails.
#guard art32_1 .DK ⟨.DK, .activity⟩ ⟨.DE, .activity⟩ == ⟨.DK, .activity⟩
-- A residence-based independent right in a State other than the State of residence prevails.
#guard art32_1 .DK ⟨.SE, .residence⟩ ⟨.DE, .activity⟩ == ⟨.SE, .residence⟩

-- Art. 32(3), from 2 November 2028. A child with derivative rights from a parent pensioner in
-- Germany, a parent working in France and residence in Belgium: the activity prevails.
def rights : List DerivativeRight :=
  [⟨.DE, .pension, 300⟩, ⟨.FR, .activity, 120⟩, ⟨.BE, .residence, 0⟩]
#guard art32_3 .reformed .BE rights == some .FR
-- Under the former text, Art. 32(3) does not exist.
#guard art32_3 .current .BE rights == none
-- Two parents working in Germany and in France, the child residing in France: France.
def twoWorkers : List DerivativeRight := [⟨.DE, .activity, 200⟩, ⟨.FR, .activity, 100⟩]
#guard art32_3 .reformed .FR twoWorkers == some .FR
-- The child resides in Italy: the longest period of insurance under a pension scheme, Germany.
#guard art32_3 .reformed .IT twoWorkers == some .DE
-- Equal periods: the text does not single out one State.
#guard art32_3 .reformed .IT [⟨.DE, .activity, 200⟩, ⟨.FR, .activity, 200⟩] == none

/-! ## Art. 33: substantial benefits in kind -/

-- A wheelchair recognised by the Dutch institution on 1 March 2026; the person becomes insured
-- in Belgium on 1 June 2026 and receives the wheelchair on 1 September 2026: the Dutch
-- institution pays.
def wheelchair : SubstantialBenefit :=
  { listed := true, recognisedBy := .NL, recognised := ⟨2026, 3, 1⟩,
    newInsurance := ⟨2026, 6, 1⟩, awarded := ⟨2026, 9, 1⟩ }
#guard substantialPayer wheelchair .BE == .NL
-- Recognised after the change of insurance: the competent institution pays.
#guard substantialPayer { wheelchair with recognised := ⟨2026, 7, 1⟩ } .BE == .BE

/-! ## Arts. 33a and 34: long-term care -/

-- A benefit listed in Annex XII as coordinated under Chapter 8 (family benefits), as an
-- illustration.
def listed : LongTermCareBenefit := { annexXII := some 8 }
#guard ltcChapter .reformed listed == 8
#guard ltcChapter .reformed { listed with atLeastAsFavourable := false } == 1
#guard ltcChapter .current listed == 1
#guard art34Applies .reformed listed

-- A care allowance of 700 a month from the competent State; benefits in kind for the same
-- purpose received in the State of residence, valued at 400, of which 350 could be claimed.
def care : LtcOverlap := { cash := 700, inKindReceived := true, claimable := 350, value := 400 }
#guard reducedCash .current care == 350
#guard reducedCash .reformed care == 300
#guard reducedCash .reformed { care with inKindReceived := false } == 700
-- Benefits in kind worth more than the cash: the cash benefit is not paid.
#guard reducedCash .reformed { care with value := 900 } == 0
-- Art. 87b(5): applied for on 1 June 2028, the benefit keeps the former Art. 34(1) in 2029
-- (deduction of the amount claimable); applied for in 2029, the new one (deduction of the value).
#guard reducedCash (chapterVersion .longTermCare ⟨2029, 1, 1⟩ ⟨2028, 6, 1⟩) care == 350
#guard reducedCash (chapterVersion .longTermCare ⟨2029, 1, 1⟩ ⟨2029, 1, 1⟩) care == 300
-- Art. 34(2): an agreement may not give less than the rule of para. 1.
#guard agreementLawful .reformed care 300
#guard !agreementLawful .reformed care 250

/-! ## Art. 35: reimbursement between institutions -/

-- The frontier worker's benefits in France, 1200 of actual expenditure.
#guard claim ⟨.art17, .FR, .FR, .LU⟩ .actualExpenditure 1200 == some (.FR, .LU, 1200)
#guard claim ⟨.art17, .FR, .FR, .LU⟩ (.fixedAmount 900) 1200 == some (.FR, .LU, 900)
#guard claim ⟨.art17, .FR, .FR, .LU⟩ .waived 1200 == some (.FR, .LU, 0)
#guard claim ⟨.art18, .LU, .LU, .LU⟩ .actualExpenditure 1200 == none

end EuLaw.Social.SicknessBenefitsTests

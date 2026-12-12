import EuLawLean.Health.CrossBorderHealthcareRights

/-!
# Tests: Directive 2011/24/EU, relationship with Regulation 883/2004, costs and final provisions

Illustrative cases; amounts in euro cents, not taken from any national tariff.
-/

namespace EuLaw.Health.CrossBorderHealthcareRights.Tests

open EuLaw.Time EuLaw.Health.CrossBorderHealthcare EuLaw.Health.CrossBorderHealthcareRights

-- Art. 2: nineteen acts, point (m) is the coordination Regulations
#guard otherActs.length == 19
#guard otherActs[12]? == some .coordination

-- Art. 8(3): hip replacement, two nights; a long waiting list at home, Reg 883/2004 conditions met
def waitingHip : Request :=
  ⟨⟨true, 2, false, false, false, false⟩, true, true, false, false, false, false, false, false,
    false⟩
-- same patient, who asks for the Directive (for instance to go to a private clinic)
def waitingHipOptOut : Request := { waitingHip with patientOptsOut := true }
-- C-243/19: care available at home in time but against the patient's religious beliefs
def religiousHip : Request :=
  ⟨⟨true, 2, false, false, false, false⟩, true, false, false, true, false, false, false, true,
    false⟩

#guard route waitingHip == .regulation
#guard route waitingHipOptOut == .directive
#guard route religiousHip == .directive
#guard assess true religiousHip == .mustGrant

-- Reg 883/2004 Art. 20(2) with the State of residence as State of affiliation
#guard ({ inResidenceBasket := true, undueDelay := true } : Reg883Conditions).met
#guard !({ inResidenceBasket := true, undueDelay := false } : Reg883Conditions).met

-- Amounts: invoice EUR 10 000; the State of treatment covers EUR 9 000, home tariff EUR 7 000
def hipPublic : RouteCosts := ⟨1000000, 900000, 700000⟩
-- the State of treatment covers EUR 5 000 only: Reg 987/2009 Art. 26(7) tops up to EUR 7 000
def hipLowCover : RouteCosts := ⟨1000000, 500000, 700000⟩
-- private clinic outside the system of the State of treatment
def hipPrivate : RouteCosts := ⟨1200000, 0, 700000⟩
-- cheaper abroad: invoice EUR 6 000, home tariff EUR 7 000
def hipCheap : RouteCosts := ⟨600000, 550000, 700000⟩

#guard regulationAmount hipPublic == 900000
#guard directiveAmount hipPublic == 700000
#guard regulationAmount hipLowCover == 700000
#guard directiveAmount hipLowCover == 700000
#guard regulationAmount hipPrivate == 700000
#guard directiveAmount hipPrivate == 700000
#guard regulationAmount hipCheap == 600000
#guard directiveAmount hipCheap == 600000
-- the patient who opts out with the public provider loses EUR 2 000
#guard amountUnder (route waitingHip) hipPublic == 900000
#guard amountUnder (route waitingHipOptOut) hipPublic == 700000

-- Art. 3(b) and C-636/19: Dutch pensioner resident in Belgium, Art. 24 of Reg 883/2004
def dutchPensioner : Person := ⟨false, true, false, false, false⟩
-- third-country national covered by Reg 1231/2010
def thirdCountryWorker : Person := ⟨false, false, true, true, false⟩
-- third-country national without any of the grounds
def uninsured : Person := ⟨false, false, true, false, false⟩

#guard insuredGround dutchPensioner == some .coordination
#guard insuredGround thirdCountryWorker == some .thirdCountry
#guard insuredGround uninsured == none

-- Art. 3(c)
#guard affiliationFor .coordination (some .NL) .BE == some .NL
#guard affiliationFor .thirdCountry none .BE == some .BE
#guard affiliationFor .coordination none .BE == none
-- Reg 987/2009 Art. 26(1): pension State NL bears the cost; fixed amounts move it to residence
#guard authorisingState .NL .BE false == .NL
#guard authorisingState .NL .BE true == .BE

-- Art. 3(d) and C-115/24: aligners from a German clinic for an Austrian patient
def remote : Delivery := ⟨true, false⟩
-- scan by the Austrian partner dentist, patient in the chair
def scan : Delivery := ⟨false, true⟩
-- video link used during an examination with the patient present
def videoInSurgery : Delivery := ⟨true, true⟩

#guard telemedicine remote
#guard !telemedicine scan
#guard !telemedicine videoInSurgery
#guard (serviceEpisode .AT .AT .DE remote).crossBorder
#guard (serviceEpisode .AT .AT .DE remote).treatment == .DE
#guard !(serviceEpisode .AT .AT .AT scan).crossBorder
-- Art. 4(1)(a), C-115/24 point 3: German law for the remote part
#guard applicableLaw (serviceEpisode .AT .AT .DE remote) == .DE
#guard applicableLaw (serviceEpisode .AT .AT .AT scan) == .AT

-- Art. 3(f), (k): a doctor; a healer recognised only by the State of treatment
#guard mayIssuePrescription ⟨true, true, false, true⟩
#guard healthProfessional ⟨false, false, true, true⟩
#guard !mayIssuePrescription ⟨false, false, true, true⟩

-- Art. 4(3): quota for foreign patients on planning grounds, published in advance
#guard accessMeasureLawful ⟨true, true, false, true⟩
#guard !accessMeasureLawful ⟨true, true, false, false⟩

-- Art. 7(2)(a): a pensioner resident in Spain with a German pension, treated in Germany; Spain as
-- State of affiliation assumes the fixed-amount case of Reg 883/2004 Art. 27(5) (Spain is in
-- Annex 3 of Reg 987/2009); Annex IV listing of Germany is an input
def annexIV : CostSituation := ⟨.ES, .DE, true, false, false, .DE⟩
-- Art. 7(2)(b): outpatient care, not under Reg 883/2004, in the State in the end responsible
def endResp : CostSituation := ⟨.ES, .DE, false, false, false, .DE⟩
-- the same care subject to prior authorisation: Art. 7(1)
def endRespAuthorised : CostSituation := ⟨.ES, .DE, false, true, false, .DE⟩
-- ordinary case: Belgian insured treated in France
def ordinary : CostSituation := ⟨.BE, .FR, false, false, false, .BE⟩

#guard costRule annexIV == .asResident && payer annexIV == .DE
#guard costRule endResp == .endResponsible && payer endResp == .DE
#guard payer endRespAuthorised == .ES
#guard costRule ordinary == .affiliation && payer ordinary == .BE

-- Art. 7(7) and C-489/23: hospitalisation document from a doctor of the public system
def romanianDocument : Condition := ⟨true, false, true, .financialStability, true, false⟩
def romanianCostControl : Condition := ⟨true, false, true, .costControl, true, false⟩
-- referral by the general practitioner, as for domestic care, no obstacle found
def gpReferral : Condition := ⟨true, false, false, .none, true, true⟩

#guard !conditionLawful romanianDocument
#guard !conditionLawful romanianCostControl
#guard conditionLawful gpReferral
#guard !conditionLawful { gpReferral with sameAsDomestic := false }

-- Art. 7(9) to (11): knee surgery claim of the first module, limitation capping at EUR 5 000
def knee : Claim := ⟨800000, 650000, true, false⟩
def cap : Limitation := ⟨true, true, false, true, 500000⟩
def capDisproportionate : Limitation := { cap with necessaryProportionate := false }

#guard amountDueLimited false false false (some cap) knee == 500000
#guard amountDueLimited true true false (some cap) knee == 650000
#guard amountDueLimited false false false (some capDisproportionate) knee == 650000
#guard amountDueLimited false false false none knee == 650000
#guard notificationOutstanding { cap with notified := false }
#guard !notificationOutstanding cap

-- Art. 7(6), Art. 8(1), (2), (7)
#guard mechanismCompliant ⟨true, true, true, true⟩
#guard !systemCompliant ⟨true, false, true, false⟩

-- Art. 8(4): suspected rare disease, no national expert
#guard scientificAdviceAllowed true false false
#guard scientificAdviceAllowed true true true
#guard !scientificAdviceAllowed true true false
#guard !scientificAdviceAllowed false false false

-- Art. 9(5): estimate EUR 7 500 against a home tariff of EUR 6 500
def notice : PriorNotification := ⟨true, true, 750000⟩
#guard confirmedAmount notice knee == some 650000
#guard confirmedAmount { notice with offered := false } knee == none
#guard settlement true == .betweenInstitutions
#guard settlement false == .toPatient

-- Art. 9(1) to (4) with the first module's procedure of C-777/18
#guard proceduresCompliant ⟨true, true, true⟩ ⟨31, 23, true, true, true, true⟩

-- Art. 10
#guard assistanceCompliant ⟨true, true, true, true⟩
#guard !assistanceCompliant ⟨true, true, true, false⟩

-- Art. 11(1): Belgian patient treated in France, French prescription presented in Belgium
#guard continuityDuty .BE .FR .FR .BE true
#guard !continuityDuty .BE .FR .FR .FR true
#guard !continuityDuty .BE .FR .FR .BE false
-- C-222/18: Hungarian pharmacy, order form without patient name
#guard !mustDispense ⟨true, false, false, false, false, false, false⟩

-- Art. 11(2), (5): Commission deadlines and instruments
#guard measureDeadline .prescriptionElements == some ⟨2012, 12, 25⟩
#guard measureDeadline .patientInformation == some ⟨2012, 10, 25⟩
#guard measureDeadline .exclusions == some ⟨2012, 10, 25⟩
#guard measureDeadline .ePrescriptionGuidelines == none
#guard instrument .exclusions == .delegatedAct
#guard instrument .productIdentification == .regulatoryProcedure

-- Art. 16(2): referral on 30 November 2026, three months
#guard councilDeadline ⟨2026, 11, 30⟩ == ⟨2027, 2, 28⟩

-- Art. 17(1): periods ending in 2016, 2021, 2026
#guard delegationPeriodEnd 0 == ⟨2016, 4, 24⟩
#guard delegationPeriodEnd 2 == ⟨2026, 4, 24⟩
#guard delegationReportDue == ⟨2015, 10, 24⟩

-- Arts. 17, 18: delegation active in 2026 without revocation
#guard delegationActive none ⟨2026, 12, 12⟩
#guard !delegationActive none ⟨2011, 4, 23⟩
-- revocation decided 1 March 2027 with effect from 1 July 2027
def revocation : Revocation := ⟨⟨2027, 3, 1⟩, some ⟨2027, 7, 1⟩⟩
#guard revocation.effective == ⟨2027, 7, 1⟩
#guard delegationActive (some revocation) ⟨2027, 6, 30⟩
#guard !delegationActive (some revocation) ⟨2027, 7, 1⟩
-- Art. 18(3): a delegated act in force since 2020 stays valid
#guard unaffectedByRevocation revocation ⟨2020, 5, 1⟩
#guard !unaffectedByRevocation revocation ⟨2027, 8, 1⟩
-- immediate revocation
#guard (⟨⟨2027, 3, 1⟩, none⟩ : Revocation).effective == ⟨2027, 3, 1⟩

end EuLaw.Health.CrossBorderHealthcareRights.Tests

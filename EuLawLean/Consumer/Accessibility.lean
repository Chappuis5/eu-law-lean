import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Company.Accounting

/-!
# Directive (EU) 2019/882 on the accessibility requirements for products and services

The European Accessibility Act. ELI: <http://data.europa.eu/eli/dir/2019/882/oj>. Text used:
the original text published in OJ L 151 of 7 June 2019, p. 70 (CELEX 32019L0882), retrieved from
CELLAR on 11 December 2026. CELLAR records no amending act and no corrigendum, so this is the text
in force. Pending proposals were not checked against their text; none is modelled.

The Court of Justice judgment C-646/24 of 19 March 2026 is linked to the Directive by CELLAR, but
its text was not read in this run; it is not cited or modelled.

## Checked figures and rules

* Art. 2(1): products placed on the market after 28 June 2025: consumer general purpose computer
  hardware systems and their operating systems; payment terminals; ATMs, ticketing machines,
  check-in machines and interactive information terminals dedicated to covered services (not
  those integrated in vehicles, aircraft, ships or rolling stock); consumer terminal equipment
  with interactive computing capability for electronic communications services and for
  audiovisual media services; e-readers.
* Art. 2(2): services provided to consumers after 28 June 2025: electronic communications
  services (except transmission services for machine-to-machine services); access to
  audiovisual media services; five elements of air, bus, rail and waterborne passenger transport
  (websites, mobile services, electronic tickets and ticketing, transport information limited for
  screens to interactive screens in the Union, interactive self-service terminals in the Union not
  integrated in vehicles), of which only the terminals apply to urban, suburban and regional
  transport; consumer banking services; e-books and dedicated software; e-commerce services.
* Art. 2(3): answering emergency communications to the single European emergency number 112.
* Art. 2(4): the five exclusions of website and mobile application content.
* Art. 3(23) and (24): a microenterprise employs fewer than 10 persons and has an annual
  turnover not exceeding EUR 2 million or an annual balance sheet total not exceeding EUR 2
  million; an SME employs fewer than 250 persons and has a turnover not exceeding EUR 50 million
  or a balance sheet total not exceeding EUR 43 million, and is not a microenterprise.
* Art. 4(2) and (3): Section I of Annex I applies to all products, Section II to all products
  except self-service terminals, Section III to all services except urban, suburban and regional
  transport, Section IV to all services; Art. 4(8): Section V to the answering of 112.
* Art. 4(5): microenterprises providing services are exempt from the requirements of Art. 4(3)
  (Sections III and IV). Microenterprises dealing with products are not.
* Art. 5: services complying with the passenger rights Regulations are deemed to comply with the
  corresponding requirements; additional requirements apply in full.
* Arts. 7(3), 8(2)(a), 9(7), 12(2) and 14(3): five-year retention periods.
* Art. 11: an importer or distributor marketing under its own name or modifying a product in a
  way that may affect compliance is treated as the manufacturer.
* Art. 14: the requirements apply only to the extent that compliance does not fundamentally
  alter the product or service (14(1)(a)) and does not impose a disproportionate burden
  (14(1)(b)); the assessment is documented (14(3)), except by microenterprises dealing with
  products, which give the facts on request (14(4)); microenterprises providing services have no
  Art. 14 duty at all, since Art. 4(5) exempts them from "any obligations relating to the
  compliance" with the Art. 4(3) requirements (recital 70); service providers relying on 14(1)(b) renew
  the assessment when the service is altered, on request, and at least every five years (14(5));
  funding for accessibility from other sources bars reliance on 14(1)(b) (14(6)); reliance is
  notified to the market surveillance authority or the authority checking services, except by
  microenterprises (14(8)). Art. 14(7): a first delegated act by 28 June 2020, applying at the
  earliest from 28 June 2025.
* Art. 15(1) and (4): presumption of conformity from harmonised standards and technical
  specifications.
* Art. 20(1) and (7): corrective action first, withdrawal only if corrective action fails;
  provisional measures deemed justified absent objection within three months.
* Art. 22(1): the seven findings of formal non-compliance.
* Art. 26(2): delegations under Arts. 12(3) and 14(7) for five years from 27 June 2019, report
  nine months before the end.
* Art. 31: transposition by 28 June 2022, application from 28 June 2025; Member States may defer
  the 112 obligations of Art. 4(8) to 28 June 2027 at the latest.
* Art. 32(1): transitional period ending on 28 June 2030 for products lawfully used before;
  service contracts agreed before 28 June 2025 continue without alteration until they expire, but
  no longer than five years from that date (28 June 2030). Art. 32(2): Member States may allow
  self-service terminals lawfully used before 28 June 2025 until the end of their economically
  useful life, but no longer than 20 years after their entry into use.
* Art. 33(1): first Commission report by 28 June 2030.
* Art. 34: entry into force on the twentieth day after publication, 27 June 2019.

## Assumptions

* Art. 2(1) and (2) say "after 28 June 2025" while Art. 31(2) applies the measures "from
  28 June 2025". Both readings are kept (`DayReading`); the default reading includes 28 June 2025
  itself, and the two readings differ on that day only.
* Art. 32(1), first subparagraph: "before that date" follows a sentence whose only date is
  28 June 2030; recital 101 reads it as the date of application. Both readings are kept
  (`ThatDateReading`); the 28 June 2030 bound holds under either.
* All periods of Art. 32 and the "no longer than" caps are inclusive of their last day. The
  five-year periods are counted with Regulation 1182/71 (`Period.years 5`) without the working-day
  extension, since they are retention or renewal periods and not time limits for an act.
* Art. 3(23): the figures are taken as given; recital 53 refers to Recommendation 2003/361 and
  its rules on partner and linked enterprises, which are not modelled. The definition differs
  from the micro-undertaking of Directive 2013/34 (`EuLaw.Company.Accounting`), which is proved.
* Art. 14(1): "only to the extent" applies requirement by requirement; a case here is one
  requirement, and fundamental alteration and disproportionate burden are Boolean findings (the
  Annex VI criteria are not quantified).
* Art. 2(4)(c): maps not intended for navigational use are excluded outright; navigational maps
  are excluded if the essential information is provided in an accessible digital manner.
* Art. 2(1)(b)(ii): whether a terminal is dedicated to covered services is an input.

Not modelled: the content of Annexes I to V (the accessibility requirements, examples, built
environment, conformity procedure, service information), Annex VI criteria, Arts. 1, 6, 10, 16
to 19, 21, 23 to 25, 27 to 30, 35; Art. 2(5) (without prejudice to Directive 2017/1564 and
Regulation 2017/1563).
-/

namespace EuLaw.Consumer.Accessibility

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 14(7), 26, 31, 32, 33, 34) -/

/-- Art. 34: publication in OJ L 151 of 7 June 2019. -/
def publication : Date := ⟨2019, 6, 7⟩

/-- Art. 34: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 34 (confirmed by Art. 26(2), "from 27 June 2019"): 27 June 2019. -/
theorem inForce_eq : inForce = ⟨2019, 6, 27⟩ := by decide

/-- Art. 31(1): transposition by 28 June 2022. -/
def transpositionDeadline : Date := ⟨2022, 6, 28⟩

/-- Art. 31(2): the national measures apply from 28 June 2025. -/
def applicationDate : Date := ⟨2025, 6, 28⟩

/-- Art. 31(3): latest date from which the 112 obligations of Art. 4(8) may apply. -/
def emergencyLatest : Date := ⟨2027, 6, 28⟩

/-- Art. 32(1): end of the transitional period, five years from 28 June 2025. -/
def transitionEnd : Date := applicationDate.addMonths 60

/-- Art. 32(1): the transitional period and the five-year cap on contracts both end on
28 June 2030. -/
theorem transitionEnd_eq : transitionEnd = ⟨2030, 6, 28⟩ := by decide

/-- Art. 33(1): first Commission report by 28 June 2030. -/
def firstReport : Date := ⟨2030, 6, 28⟩

/-- Art. 33(1): the first report falls on the last day of the transitional period. -/
theorem firstReport_eq_transitionEnd : firstReport = transitionEnd := by decide

/-- Art. 14(7): the first delegated act on Annex VI is due by 28 June 2020. -/
def annexVIDelegatedActDue : Date := ⟨2020, 6, 28⟩

/-- Art. 14(7): such an act applies at the earliest from 28 June 2025. -/
def annexVIActApplicable (start : Date) : Bool := decide (applicationDate ≤ start)

/-- Art. 26(2): the delegations run from 27 June 2019, the date of entry into force. -/
def delegationStart : Date := ⟨2019, 6, 27⟩

/-- Art. 26(2) and Art. 34: the delegation starts on the date of entry into force. -/
theorem delegationStart_eq_inForce : delegationStart = inForce := by
  rw [inForce_eq]; rfl

/-- Art. 26(2): the delegations under Arts. 12(3) and 14(7) run for five years from 27 June 2019
(tacitly extended unless opposed). -/
def delegationEnd : Date := delegationStart.addMonths 60

/-- Art. 26(2): the Commission reports on the delegation nine months before the end of the
five-year period. -/
def delegationReportDue : Date := delegationStart.addMonths 51

/-- Art. 26(2): end of the first period 27 June 2024, report by 27 September 2023. -/
theorem delegation_dates :
    delegationEnd = ⟨2024, 6, 27⟩ ∧ delegationReportDue = ⟨2023, 9, 27⟩ := by decide

/-! ## Art. 2: scope -/

/-- Reading of the first day of scope (Assumptions): Art. 2(1) and (2) say "after 28 June 2025",
Art. 31(2) "from 28 June 2025". -/
inductive DayReading where
  /-- Art. 31(2): from 28 June 2025 inclusive (default). -/
  | fromApplication
  /-- Literal Art. 2(1) and (2): strictly after 28 June 2025. -/
  | strictlyAfter
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2) with Art. 31(2): the date of placing on the market or of provision is
covered. -/
def coveredDate : DayReading → Date → Bool
  | .fromApplication, d => decide (applicationDate ≤ d)
  | .strictlyAfter, d => decide (applicationDate < d)

/-- Art. 2(1) and (2): the two readings differ only on 28 June 2025 itself. -/
theorem readings_differ_only_on_application_day (d : Date)
    (h : d.toDays ≠ applicationDate.toDays) :
    coveredDate .fromApplication d = coveredDate .strictlyAfter d := by
  show decide (applicationDate.toDays ≤ d.toDays) = decide (applicationDate.toDays < d.toDays)
  by_cases h1 : applicationDate.toDays < d.toDays
  · have h2 : applicationDate.toDays ≤ d.toDays := by omega
    simp [h1, h2]
  · have h2 : ¬ applicationDate.toDays ≤ d.toDays := by omega
    simp [h1, h2]

/-- Art. 2(1) with Art. 3(29), (38), (39), (42): the product categories. -/
inductive Product where
  /-- Art. 2(1)(a), Art. 3(39): consumer general purpose computer hardware system. -/
  | computerHardware
  /-- Art. 2(1)(a), Art. 3(38): operating system for such hardware. -/
  | operatingSystem
  /-- Art. 2(1)(b)(i), Art. 3(29): payment terminal. -/
  | paymentTerminal
  /-- Art. 2(1)(b)(ii): automated teller machine. -/
  | atm
  /-- Art. 2(1)(b)(ii): ticketing machine. -/
  | ticketingMachine
  /-- Art. 2(1)(b)(ii): check-in machine. -/
  | checkInMachine
  /-- Art. 2(1)(b)(ii): interactive self-service terminal providing information; the flag
      records installation as an integrated part of a vehicle, aircraft, ship or rolling stock. -/
  | infoTerminal (integratedInVehicle : Bool)
  /-- Art. 2(1)(c): consumer terminal equipment for electronic communications services. -/
  | commsTerminal
  /-- Art. 2(1)(d), Art. 3(7): consumer terminal equipment for audiovisual media services. -/
  | avTerminal
  /-- Art. 2(1)(e), Art. 3(42): e-reader. -/
  | eReader
  /-- Any other product. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1)(b): self-service terminals (payment terminals and the terminals of point (ii)). -/
def Product.selfServiceTerminal : Product → Bool
  | .paymentTerminal | .atm | .ticketingMachine | .checkInMachine | .infoTerminal _ => true
  | _ => false

/-- Art. 2(1)(b)(ii): the terminals that must be dedicated to the provision of covered
services. -/
def Product.needsDedication : Product → Bool
  | .atm | .ticketingMachine | .checkInMachine | .infoTerminal _ => true
  | _ => false

/-- Art. 2(1): the product is of a listed kind (integrated information terminals excluded). -/
def Product.listed : Product → Bool
  | .infoTerminal integrated => !integrated
  | .other => false
  | _ => true

/-- Art. 2(1): a product placed on the market. -/
structure ProductCase where
  /-- Art. 2(1): kind of product. -/
  kind : Product
  /-- Art. 2(1)(b)(ii): the terminal is dedicated to the provision of covered services. -/
  dedicatedToCoveredService : Bool := true
  /-- Art. 3(16): date of placing on the market. -/
  placed : Date
  deriving Repr

/-- Art. 2(1): the product falls within the scope of the Directive. -/
def productInScope (r : DayReading) (p : ProductCase) : Bool :=
  p.kind.listed && (!p.kind.needsDedication || p.dedicatedToCoveredService) &&
    coveredDate r p.placed

/-- Art. 2(2)(c), Art. 3(31) to (34): the transport modes covered. -/
inductive Mode where
  /-- Art. 3(31). -/
  | air
  /-- Art. 3(32). -/
  | bus
  /-- Art. 3(33). -/
  | rail
  /-- Art. 3(34). -/
  | waterborne
  deriving DecidableEq, Repr

/-- Art. 2(2)(c)(i) to (v): the elements of passenger transport services. -/
inductive TransportElement where
  /-- Art. 2(2)(c)(i): websites. -/
  | website
  /-- Art. 2(2)(c)(ii): mobile device-based services including mobile applications. -/
  | mobile
  /-- Art. 2(2)(c)(iii), Art. 3(43) and (44): electronic tickets and ticketing services. -/
  | eTicket
  /-- Art. 2(2)(c)(iv): transport information; `viaScreen` for information screens, which
      are covered only if interactive and located in the Union. -/
  | information (viaScreen interactiveScreenInUnion : Bool)
  /-- Art. 2(2)(c)(v): interactive self-service terminal; covered if in the Union and not an
      integrated part of a vehicle, aircraft, ship or rolling stock. -/
  | interactiveTerminal (inUnion integratedInVehicle : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(2)(c): the element is covered; for urban, suburban and regional transport services
(Art. 3(35) and (36)) only point (v) applies. -/
def TransportElement.covered (urbanSuburbanRegional : Bool) : TransportElement → Bool
  | .interactiveTerminal inUnion integrated => inUnion && !integrated
  | .information viaScreen interactive => !urbanSuburbanRegional && (!viaScreen || interactive)
  | _ => !urbanSuburbanRegional

/-- Art. 2(2): the service categories. -/
inductive Service where
  /-- Art. 2(2)(a), Art. 3(8): electronic communications services; the flag marks transmission
      services used for machine-to-machine services, which are excluded. -/
  | electronicComms (machineToMachineTransmission : Bool)
  /-- Art. 2(2)(b), Art. 3(6): services providing access to audiovisual media services. -/
  | avAccess
  /-- Art. 2(2)(c): an element of a passenger transport service; the flag marks urban,
      suburban and regional transport services (Art. 3(35) and (36)). -/
  | transport (mode : Mode) (urbanSuburbanRegional : Bool) (e : TransportElement)
  /-- Art. 2(2)(d), Art. 3(28): consumer banking services. -/
  | consumerBanking
  /-- Art. 2(2)(e), Art. 3(41): e-books and dedicated software. -/
  | eBooks
  /-- Art. 2(2)(f), Art. 3(30): e-commerce services. -/
  | eCommerce
  /-- Any other service. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(2): the service is of a listed kind. -/
def Service.listed : Service → Bool
  | .electronicComms m2m => !m2m
  | .transport _ usr e => e.covered usr
  | .other => false
  | _ => true

/-- Art. 4(3), Art. 3(35) and (36): urban, suburban or regional transport service. -/
def Service.urbanSuburbanRegional : Service → Bool
  | .transport _ usr _ => usr
  | _ => false

/-- Art. 2(2): a service provided. -/
structure ServiceCase where
  /-- Art. 2(2): kind of service. -/
  kind : Service
  /-- Art. 2(2), Art. 3(22): provided to consumers. -/
  toConsumers : Bool := true
  /-- Art. 2(2): date of provision. -/
  provided : Date
  deriving Repr

/-- Art. 2(2): the service falls within the scope of the Directive (without prejudice to the
transitional measures of Art. 32). -/
def serviceInScope (r : DayReading) (s : ServiceCase) : Bool :=
  s.kind.listed && s.toConsumers && coveredDate r s.provided

/-- Art. 2(3): the answering of emergency communications to 112 is covered. -/
def emergency112Covered : Bool := true

/-- Art. 2(4): content of websites and mobile applications. -/
inductive WebContent where
  /-- Art. 2(4)(a): pre-recorded time-based media, with publication date. -/
  | prerecordedMedia (published : Date)
  /-- Art. 2(4)(b): office file formats, with publication date. -/
  | officeFile (published : Date)
  /-- Art. 2(4)(c): online maps and mapping services. -/
  | onlineMap (navigational essentialInfoAccessible : Bool)
  /-- Art. 2(4)(d): third-party content; the flag marks content funded, developed by or under
      the control of the economic operator. -/
  | thirdParty (operatorFundedDevelopedOrControlled : Bool)
  /-- Art. 2(4)(e): archives; the flag marks content updated or edited after 28 June 2025. -/
  | archive (updatedAfterApplication : Bool)
  /-- Any other content. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(4): the content is excluded from the Directive. -/
def WebContent.excluded : WebContent → Bool
  | .prerecordedMedia p => decide (p < applicationDate)
  | .officeFile p => decide (p < applicationDate)
  | .onlineMap nav ess => !nav || ess
  | .thirdParty ctl => !ctl
  | .archive upd => !upd
  | .other => false

/-! ## Art. 3: economic operators, microenterprises and SMEs -/

/-- Art. 3(17) to (21): the economic operators. -/
inductive Role where
  /-- Art. 3(17). -/
  | manufacturer
  /-- Art. 3(18). -/
  | authorisedRepresentative
  /-- Art. 3(19). -/
  | importer
  /-- Art. 3(20). -/
  | distributor
  /-- Art. 3(4). -/
  | serviceProvider
  deriving DecidableEq, Repr

/-- Arts. 7 to 12 (Chapter III): economic operators dealing with products. -/
def Role.dealsWithProducts : Role → Bool
  | .serviceProvider => false
  | _ => true

/-- Art. 3(23) and (24): size figures of an enterprise (amounts in euro cents). -/
structure Enterprise where
  /-- Persons employed. -/
  persons : Nat
  /-- Annual turnover, in cents. -/
  turnoverCents : Nat
  /-- Annual balance sheet total, in cents. -/
  balanceSheetCents : Nat
  deriving DecidableEq, Repr

/-- Art. 3(23): EUR 2 million, in cents. -/
def microCeilingCents : Nat := 200000000

/-- Art. 3(23): microenterprise: fewer than 10 persons and a turnover or a balance sheet total
not exceeding EUR 2 million. -/
def isMicro (e : Enterprise) : Bool :=
  decide (e.persons < 10) &&
    (decide (e.turnoverCents ≤ microCeilingCents) || decide (e.balanceSheetCents ≤ microCeilingCents))

/-- Art. 3(24): SME: fewer than 250 persons and a turnover not exceeding EUR 50 million or a
balance sheet total not exceeding EUR 43 million, excluding microenterprises. -/
def isSME (e : Enterprise) : Bool :=
  decide (e.persons < 250) &&
    (decide (e.turnoverCents ≤ 5000000000) || decide (e.balanceSheetCents ≤ 4300000000)) &&
    !isMicro e

/-- Art. 3(23): characterisation of microenterprises. -/
theorem isMicro_iff (e : Enterprise) :
    isMicro e = true ↔
      e.persons < 10 ∧ (e.turnoverCents ≤ 200000000 ∨ e.balanceSheetCents ≤ 200000000) := by
  unfold isMicro microCeilingCents
  by_cases h1 : e.turnoverCents ≤ 200000000 <;> by_cases h2 : e.balanceSheetCents ≤ 200000000 <;>
    by_cases h3 : e.persons < 10 <;> simp [h1, h2, h3]

/-- Art. 3(24): microenterprises and SMEs are disjoint. -/
theorem micro_not_sme (e : Enterprise) (h : isMicro e = true) : isSME e = false := by
  simp [isSME, h]

/-- Art. 3(23): an enterprise with fewer persons and lower figures than a microenterprise is a
microenterprise. -/
theorem isMicro_mono {a b : Enterprise} (hp : a.persons ≤ b.persons)
    (ht : a.turnoverCents ≤ b.turnoverCents) (hb : a.balanceSheetCents ≤ b.balanceSheetCents)
    (h : isMicro b = true) : isMicro a = true := by
  rw [isMicro_iff] at h ⊢
  omega

/-- Helper for Art. 3(23): the same figures in euros, as the criteria of Directive 2013/34. -/
def Enterprise.accountingFigures (e : Enterprise) : EuLaw.Company.Accounting.Figures :=
  ⟨e.balanceSheetCents / 100, e.turnoverCents / 100, e.persons⟩

/-- Art. 3(23): the microenterprise of this Directive is not the micro-undertaking of Art. 3(1)
of Directive 2013/34 (as amended by Delegated Directive 2023/2775): neither implies the other. -/
theorem micro_differs_from_accounting :
    (∃ e : Enterprise, isMicro e = true ∧
      EuLaw.Company.Accounting.withinLimits
        (EuLaw.Company.Accounting.microLimits .delegated2023) e.accountingFigures = false) ∧
    (∃ e : Enterprise, isMicro e = false ∧
      EuLaw.Company.Accounting.withinLimits
        (EuLaw.Company.Accounting.microLimits .delegated2023) e.accountingFigures = true) :=
  ⟨⟨⟨9, 150000000, 150000000⟩, by decide⟩, ⟨⟨12, 50000000, 30000000⟩, by decide⟩⟩

/-! ## Art. 4: which sections of Annex I apply -/

/-- Art. 4 and Annex I: the sections of accessibility requirements. -/
inductive AnnexISection where
  /-- Annex I, Section I: general requirements for all products. -/
  | generalProducts
  /-- Annex I, Section II: products other than self-service terminals. -/
  | productsExceptTerminals
  /-- Annex I, Section III: general requirements for services. -/
  | generalServices
  /-- Annex I, Section IV: additional requirements for specific services. -/
  | specificServices
  /-- Annex I, Section V: answering of 112 by the most appropriate PSAP. -/
  | emergency112
  deriving DecidableEq, Repr

/-- Art. 4(2): Section I for all products; Section II for all products except self-service
terminals. The size of the economic operator plays no role. -/
def productSections (p : Product) : List AnnexISection :=
  if p.selfServiceTerminal then [.generalProducts] else [.generalProducts, .productsExceptTerminals]

/-- Art. 4(3) and (5): Section III for services other than urban, suburban and regional
transport, Section IV for all services; microenterprises providing services are exempt from
both. -/
def serviceSections (s : Service) (micro : Bool) : List AnnexISection :=
  if micro then []
  else if s.urbanSuburbanRegional then [.specificServices]
  else [.generalServices, .specificServices]

/-- Art. 4(8): Section V applies to the answering of 112. -/
def emergencySections : List AnnexISection := [.emergency112]

/-- Art. 4(5): a microenterprise providing services is exempt from all requirements of
Art. 4(3). -/
theorem micro_service_exempt (s : Service) : serviceSections s true = [] := by
  simp [serviceSections]

/-- Art. 4(5), non-vacuity: a provider that is not a microenterprise must meet Section IV. -/
theorem non_micro_service_bound (s : Service) :
    AnnexISection.specificServices ∈ serviceSections s false := by
  unfold serviceSections
  cases s.urbanSuburbanRegional <;> simp

/-- Art. 4(2) and (5), counterexample: the microenterprise exemption does not reach products;
Section I applies to every product whatever the size of the manufacturer. -/
theorem products_always_section_I (p : Product) :
    AnnexISection.generalProducts ∈ productSections p := by
  unfold productSections
  cases p.selfServiceTerminal <;> simp

/-- Art. 4(2): self-service terminals are exempt from Section II, and only they. -/
theorem sectionII_iff (p : Product) :
    AnnexISection.productsExceptTerminals ∈ productSections p ↔ p.selfServiceTerminal = false := by
  unfold productSections
  cases p.selfServiceTerminal <;> simp

/-- Art. 4(3): urban, suburban and regional transport are not subject to Section III. -/
theorem urban_no_sectionIII (m : Mode) (e : TransportElement) (micro : Bool) :
    AnnexISection.generalServices ∉ serviceSections (.transport m true e) micro := by
  cases micro <;> simp [serviceSections, Service.urbanSuburbanRegional]

/-- Art. 31(3): a national date for the 112 obligations of Art. 4(8) is lawful if it lies
between 28 June 2025 and 28 June 2027. -/
def emergencyDateLawful (start : Date) : Bool :=
  decide (applicationDate ≤ start) && decide (start ≤ emergencyLatest)

/-- Art. 31(3): the 112 obligations apply, in every Member State using a lawful date, from
28 June 2027 at the latest. -/
theorem emergency_by_2027 (start d : Date) (h : emergencyDateLawful start = true)
    (hd : emergencyLatest ≤ d) : start ≤ d := by
  simp only [emergencyDateLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  have h1 : start.toDays ≤ emergencyLatest.toDays := h.2
  have h2 : emergencyLatest.toDays ≤ d.toDays := hd
  show start.toDays ≤ d.toDays
  omega

/-! ## Art. 5: passenger transport -/

/-- Art. 5: a transport service meets the Directive's information requirements if it complies
with the corresponding requirements of Regulations 261/2004, 1107/2006, 1371/2007, 1177/2010,
181/2011 (deemed compliance) and with any additional requirement of the Directive in full. -/
def art5Compliant (passengerRegulationsMet additionalRequirementsMet : Bool) : Bool :=
  passengerRegulationsMet && additionalRequirementsMet

/-! ## Art. 11 and retention periods (Arts. 7, 8, 9, 12, 14) -/

/-- Art. 11: an importer or distributor is treated as the manufacturer if it places the product
on the market under its own name or trademark, or modifies it so that compliance may be
affected. -/
def effectiveRole (r : Role) (ownNameOrTrademark modifiesAffectingCompliance : Bool) : Role :=
  if (r == .importer || r == .distributor) && (ownNameOrTrademark || modifiesAffectingCompliance)
  then .manufacturer else r

/-- Art. 11: the rule only affects importers and distributors. -/
theorem effectiveRole_other (r : Role) (a b : Bool) (h1 : r ≠ .importer) (h2 : r ≠ .distributor) :
    effectiveRole r a b = r := by
  cases r <;> simp_all [effectiveRole]

/-- Arts. 7(3), 8(2)(a), 9(7), 12(2) and 14(3): last day of a five-year retention period
starting on `start` (day number, Reg 1182/71 Art. 3(2)(c), without working-day extension). -/
def retentionLastDay (start : Date) : Nat := Period.lastDay start (.years 5)

/-- Arts. 7(3), 9(7), 12(2), 14(3): retention ends later for a later start. -/
theorem retention_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    retentionLastDay a ≤ retentionLastDay b := by
  unfold retentionLastDay Period.lastDay
  exact Date.addMonths_mono ha hb h 60

/-- Art. 13(2): service information is kept for as long as the service is in operation. -/
def serviceInfoKept (inOperation : Bool) : Bool := inOperation

/-! ## Art. 14: fundamental alteration and disproportionate burden -/

/-- Art. 14: the facts of one accessibility requirement for one economic operator. -/
structure Art14Case where
  /-- Art. 3(21): the economic operator. -/
  role : Role
  /-- Art. 3(23): the operator is a microenterprise. -/
  micro : Bool
  /-- Art. 14(1)(a): compliance requires a significant change resulting in a fundamental
      alteration of the basic nature of the product or service. -/
  fundamentalAlteration : Bool
  /-- Art. 14(1)(b) and Annex VI: compliance would impose a disproportionate burden. -/
  disproportionateBurden : Bool
  /-- Art. 14(6): funding from sources other than own resources, for improving accessibility. -/
  accessibilityFunding : Bool := false
  deriving DecidableEq, Repr

/-- Art. 14(1)(a): the operator may rely on fundamental alteration. -/
def Art14Case.reliesOnA (c : Art14Case) : Bool := c.fundamentalAlteration

/-- Art. 14(1)(b) and (6): the operator may rely on disproportionate burden, unless it received
accessibility funding. -/
def Art14Case.reliesOnB (c : Art14Case) : Bool := c.disproportionateBurden && !c.accessibilityFunding

/-- Art. 14(1): the requirement does not apply. -/
def Art14Case.exempt (c : Art14Case) : Bool := c.reliesOnA || c.reliesOnB

/-- Art. 4(5) and recital 70: a microenterprise providing services is exempt from the
requirements of Art. 4(3) and from any obligation relating to compliance with them, including
the Art. 14 assessment. -/
def Art14Case.microService (c : Art14Case) : Bool := c.micro && c.role == .serviceProvider

/-- Art. 14(3) and (4): the assessment must be documented, except by microenterprises dealing
with products (Art. 14(4)) and by microenterprises providing services (Art. 4(5)). -/
def Art14Case.mustDocument (c : Art14Case) : Bool :=
  !(c.micro && c.role.dealsWithProducts) && !c.microService

/-- Art. 14(4), second sentence: a microenterprise dealing with products relying on Art. 14(1)
gives the market surveillance authority the relevant facts on request. -/
def Art14Case.factsOnRequest (c : Art14Case) : Bool :=
  c.micro && c.role.dealsWithProducts && c.exempt

/-- Art. 14(8): reliance on Art. 14(1) is notified to the authority, except by
microenterprises. -/
def Art14Case.mustNotify (c : Art14Case) : Bool := c.exempt && !c.micro

/-- Art. 14(8): the authority to be informed. -/
inductive Authority where
  /-- Market surveillance authority of the Member State where the product is placed on the
      market. -/
  | marketSurveillance
  /-- Authority responsible for checking compliance of services (Art. 23(2)) of the Member
      State where the service is provided. -/
  | servicesCompliance
  deriving DecidableEq, Repr

/-- Art. 14(8): products go to the market surveillance authority, services to the authority
checking services. -/
def Art14Case.notifiedAuthority (c : Art14Case) : Option Authority :=
  if c.mustNotify then
    some (if c.role.dealsWithProducts then .marketSurveillance else .servicesCompliance)
  else none

/-- Art. 14(5): a service provider relying on Art. 14(1)(b) must renew its assessment: when the
service is altered, when requested by the authority, and at the latest five years after the last
assessment. -/
def Art14Case.renewalDue (c : Art14Case) (serviceAltered requested : Bool)
    (lastAssessment today : Date) : Bool :=
  c.role == .serviceProvider && !c.micro && c.reliesOnB &&
    (serviceAltered || requested || decide (retentionLastDay lastAssessment ≤ today.toDays))

/-- Art. 14(6): accessibility funding excludes disproportionate burden. -/
theorem funding_excludes_burden (c : Art14Case) (h : c.accessibilityFunding = true) :
    c.reliesOnB = false := by
  simp [Art14Case.reliesOnB, h]

/-- Art. 14(6), counterexample: funding does not exclude fundamental alteration. -/
theorem funding_keeps_alteration :
    ∃ c : Art14Case, c.accessibilityFunding = true ∧ c.exempt = true :=
  ⟨⟨.manufacturer, false, true, true, true⟩, by decide⟩

/-- Art. 14(8): a microenterprise never has to notify. -/
theorem micro_never_notifies (c : Art14Case) (h : c.micro = true) : c.mustNotify = false := by
  simp [Art14Case.mustNotify, h]

/-- Art. 4(5) with Art. 14(3), (5) and (8): a microenterprise providing services has no duty to
document, renew or notify an Art. 14 assessment. -/
theorem micro_service_no_art14_duties (c : Art14Case) (hm : c.micro = true)
    (hr : c.role = .serviceProvider) (a r : Bool) (l t : Date) :
    c.mustDocument = false ∧ c.renewalDue a r l t = false ∧ c.mustNotify = false := by
  simp [Art14Case.mustDocument, Art14Case.microService, Art14Case.renewalDue,
    Art14Case.mustNotify, hm, hr]

/-- Art. 14(3): an operator that is not a microenterprise always documents its assessment. -/
theorem non_micro_documents (c : Art14Case) (h : c.micro = false) : c.mustDocument = true := by
  simp [Art14Case.mustDocument, Art14Case.microService, h]

/-- Art. 14(5): only service providers relying on point (b) renew. -/
theorem renewal_only_services_b (c : Art14Case) (a r : Bool) (l t : Date)
    (h : c.renewalDue a r l t = true) : c.role = .serviceProvider ∧ c.reliesOnB = true := by
  simp only [Art14Case.renewalDue, Bool.and_eq_true, beq_iff_eq] at h
  exact ⟨h.1.1.1, h.1.2⟩

/-- Art. 14(5)(c): the five-year renewal date for an assessment made on a valid date is later
than the assessment. -/
theorem renewal_after_assessment (l : Date) (hl : l.Valid) : l.toDays ≤ retentionLastDay l := by
  unfold retentionLastDay Period.lastDay
  exact Date.toDays_le_addMonths hl 60

/-! ## Art. 15: presumption of conformity -/

/-- Art. 15(1) and (4): conformity with published harmonised standards, or with technical
specifications, covering a requirement gives a presumption of conformity with it. -/
def presumedConforming (harmonisedStandardCovers technicalSpecificationCovers : Bool) : Bool :=
  harmonisedStandardCovers || technicalSpecificationCovers

/-! ## Arts. 20 and 22: market surveillance -/

/-- Art. 20(1), third subparagraph: withdrawal is required only if the operator failed to take
adequate corrective action within the period set. -/
def withdrawalRequired (nonCompliant correctedInTime : Bool) : Bool :=
  nonCompliant && !correctedInTime

/-- Art. 20(1): no withdrawal where the operator corrected in time. -/
theorem no_withdrawal_if_corrected (n : Bool) : withdrawalRequired n true = false := by
  cases n <;> rfl

/-- Art. 20(7): a provisional measure is deemed justified once three months from receipt of the
information have passed without objection (Reg 1182/71). -/
def deemedJustified (hol : List Date) (received : Date) (objection : Option Date)
    (today : Date) : Bool :=
  let last := periodEnd hol received (.months 3)
  decide (last < today.toDays) &&
    match objection with
    | none => true
    | some o => decide (last < o.toDays)

/-- Art. 20(7): an objection within the period prevents the measure from being deemed
justified. -/
theorem objection_in_time (hol : List Date) (rec o t : Date)
    (h : o.toDays ≤ periodEnd hol rec (.months 3)) :
    deemedJustified hol rec (some o) t = false := by
  have : ¬ periodEnd hol rec (.months 3) < o.toDays := by omega
  simp [deemedJustified, this]

/-- Art. 22(1): findings of formal non-compliance. -/
inductive FormalNonCompliance where
  /-- Art. 22(1)(a): CE marking affixed in violation of Art. 30 of Reg 765/2008 or Art. 18. -/
  | ceMarkingWrong
  /-- Art. 22(1)(b): CE marking not affixed. -/
  | ceMarkingMissing
  /-- Art. 22(1)(c): EU declaration of conformity not drawn up. -/
  | declarationMissing
  /-- Art. 22(1)(d): EU declaration of conformity not drawn up correctly. -/
  | declarationIncorrect
  /-- Art. 22(1)(e): technical documentation not available or incomplete. -/
  | documentationIncomplete
  /-- Art. 22(1)(f): information of Art. 7(6) or Art. 9(4) absent, false or incomplete. -/
  | contactInformation
  /-- Art. 22(1)(g): another administrative requirement of Art. 7 or Art. 9 not fulfilled. -/
  | otherAdministrative
  deriving DecidableEq, Repr

/-- Art. 22: the measure for formal non-compliance: an order to end it, and restriction,
prohibition or withdrawal if it persists. -/
inductive FormalMeasure where
  /-- Art. 22(1): require the operator to put an end to the non-compliance. -/
  | requireEnd
  /-- Art. 22(2): restrict, prohibit or withdraw the product. -/
  | restrictOrWithdraw
  deriving DecidableEq, Repr

/-- Art. 22(1) and (2): the measure, depending on whether the non-compliance persists. -/
def formalMeasure (_finding : FormalNonCompliance) (persists : Bool) : FormalMeasure :=
  if persists then .restrictOrWithdraw else .requireEnd

/-! ## Art. 32: transitional measures -/

/-- Reading of "before that date" in Art. 32(1), first subparagraph (Assumptions). -/
inductive ThatDateReading where
  /-- Recital 101: the date of application, 28 June 2025 (default). -/
  | recital101
  /-- Literal: the only date in the sentence, 28 June 2030. -/
  | literal
  deriving DecidableEq, Repr

/-- Art. 32(1): the date before which the product must have been lawfully used. -/
def ThatDateReading.date : ThatDateReading → Date
  | .recital101 => applicationDate
  | .literal => transitionEnd

/-- Art. 32(1), first subparagraph: a product used by a service provider. -/
structure UsedProduct where
  /-- Date from which the provider lawfully used it for similar services. -/
  firstUsed : Date
  /-- The use was lawful. -/
  lawful : Bool := true
  /-- Recital 101: the product was replaced during the transitional period. -/
  replaced : Bool := false
  deriving DecidableEq, Repr

/-- Art. 32(1), first subparagraph: the provider may continue to use the product on day `d`. -/
def productTransition (r : ThatDateReading) (p : UsedProduct) (d : Date) : Bool :=
  p.lawful && decide (p.firstUsed < r.date) && !p.replaced && decide (d ≤ transitionEnd)

/-- Art. 32(1): under either reading, the product transition ends on 28 June 2030. -/
theorem productTransition_bound (r : ThatDateReading) (p : UsedProduct) (d : Date)
    (h : productTransition r p d = true) : d ≤ (⟨2030, 6, 28⟩ : Date) := by
  simp only [productTransition, Bool.and_eq_true, decide_eq_true_eq] at h
  rw [← transitionEnd_eq]
  exact h.2

/-- Art. 32(1), second subparagraph: a service contract. -/
structure ServiceContract where
  /-- Date the contract was agreed. -/
  agreed : Date
  /-- Last day of the contract. -/
  expiry : Date
  /-- The contract was altered. -/
  altered : Bool := false
  deriving DecidableEq, Repr

/-- Art. 32(1), second subparagraph: a contract agreed before 28 June 2025 may continue without
alteration on day `d` until it expires, but no longer than five years from that date. -/
def contractContinues (c : ServiceContract) (d : Date) : Bool :=
  decide (c.agreed < applicationDate) && !c.altered && decide (d ≤ c.expiry) &&
    decide (d ≤ transitionEnd)

/-- Art. 32(1): a continuing contract is within both its own term and the five-year cap ending
on 28 June 2030. -/
theorem contract_bound (c : ServiceContract) (d : Date) (h : contractContinues c d = true) :
    d ≤ c.expiry ∧ d ≤ (⟨2030, 6, 28⟩ : Date) := by
  simp only [contractContinues, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨_, _⟩, hexp⟩, hcap⟩ := h
  rw [← transitionEnd_eq]
  exact ⟨hexp, hcap⟩

/-- Art. 32(1): a contract agreed on or after 28 June 2025 has no transition. -/
theorem new_contract_no_transition (c : ServiceContract) (d : Date)
    (h : applicationDate ≤ c.agreed) : contractContinues c d = false := by
  have : ¬ c.agreed < applicationDate := by
    have h1 : applicationDate.toDays ≤ c.agreed.toDays := h
    show ¬ c.agreed.toDays < applicationDate.toDays
    omega
  simp [contractContinues, this]

/-- Art. 32(2): a self-service terminal used by a service provider. -/
structure Terminal where
  /-- Date of entry into use. -/
  entryIntoUse : Date
  /-- Last day of its economically useful life. -/
  endOfEconomicLife : Date
  /-- It was lawfully used for the provision of services. -/
  lawful : Bool := true
  /-- Recital 101: it was replaced. -/
  replaced : Bool := false
  deriving DecidableEq, Repr

/-- Art. 32(2): where the Member State uses the option, a terminal lawfully used before
28 June 2025 may be used on day `d` until the end of its economically useful life, but no longer
than 20 years after its entry into use. -/
def terminalContinues (memberStateOption : Bool) (t : Terminal) (d : Date) : Bool :=
  memberStateOption && t.lawful && decide (t.entryIntoUse < applicationDate) && !t.replaced &&
    decide (d ≤ t.endOfEconomicLife) && decide (d ≤ t.entryIntoUse.addMonths 240)

/-- Art. 32(2): the terminal transition ends at the latest 20 years after entry into use and at
the end of the economic life. -/
theorem terminal_bound (o : Bool) (t : Terminal) (d : Date) (h : terminalContinues o t d = true) :
    d ≤ t.endOfEconomicLife ∧ d ≤ t.entryIntoUse.addMonths 240 := by
  simp only [terminalContinues, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨_, _⟩, _⟩, _⟩, hlife⟩, hcap⟩ := h
  exact ⟨hlife, hcap⟩

/-- Art. 32(2): since entry into use precedes 28 June 2025, no terminal transition runs beyond
27 June 2045. -/
theorem terminal_absolute_bound (o : Bool) (t : Terminal) (d : Date) (hv : t.entryIntoUse.Valid)
    (h : terminalContinues o t d = true) : d ≤ (⟨2045, 6, 27⟩ : Date) := by
  simp only [terminalContinues, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨_, _⟩, hbefore⟩, _⟩, _⟩, hcap⟩ := h
  have hlast : t.entryIntoUse ≤ (⟨2025, 6, 27⟩ : Date) := by
    have h1 : applicationDate.toDays = (⟨2025, 6, 27⟩ : Date).toDays + 1 := by decide
    have h2 : t.entryIntoUse.toDays < applicationDate.toDays := hbefore
    show t.entryIntoUse.toDays ≤ (⟨2025, 6, 27⟩ : Date).toDays
    omega
  have hm := Date.addMonths_mono hv (by decide) hlast 240
  have he : (⟨2025, 6, 27⟩ : Date).addMonths 240 = ⟨2045, 6, 27⟩ := by decide
  rw [he] at hm
  have h3 : d.toDays ≤ (t.entryIntoUse.addMonths 240).toDays := hcap
  have h4 : (t.entryIntoUse.addMonths 240).toDays ≤ (⟨2045, 6, 27⟩ : Date).toDays := hm
  show d.toDays ≤ (⟨2045, 6, 27⟩ : Date).toDays
  omega

/-- Art. 32(1) and (2), counterexample: paragraph 1 is without prejudice to paragraph 2, so a
terminal may lawfully stay in use after 28 June 2030 although the general transition has
ended. -/
theorem terminal_beyond_2030 :
    ∃ (t : Terminal) (d : Date), terminalContinues true t d = true ∧
      productTransition .recital101 ⟨t.entryIntoUse, true, false⟩ d = false :=
  ⟨⟨⟨2024, 1, 10⟩, ⟨2035, 1, 1⟩, true, false⟩, ⟨2032, 1, 1⟩, by decide⟩

/-- Art. 32(2): without the national option, no terminal transition. -/
theorem terminal_needs_option (t : Terminal) (d : Date) : terminalContinues false t d = false := by
  simp [terminalContinues]

/-- Art. 35 of 32019L0882: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art35Addressees : List String := ["Member States"]

/-! ### Art. 27 of 32019L0882: committee procedure -/

/-- Art. 27(1) of 32019L0882: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art27Committee : String := "a committee"

/-- Art. 27(2) of 32019L0882: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art27ExaminationProcedure : Bool := true

/-- Art. 27(2) of 32019L0882: no provision that a missing opinion bars adoption. -/
def art27NoOpinionBars : Bool := false

end EuLaw.Consumer.Accessibility

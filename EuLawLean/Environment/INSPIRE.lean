import EuLawLean.Time.Calendar
import EuLawLean.Environment.EnvironmentalInformation
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2007/2/EC establishing an Infrastructure for Spatial Information in the European
  Community (INSPIRE): scope, themes, network services, limitations, charges and data sharing

Source: Directive 2007/2/EC of the European Parliament and of the Council of 14 March 2007,
OJ L 108, 25.4.2007, p. 1, ELI <http://data.europa.eu/eli/dir/2007/2/oj>. Version used: the
consolidated version 02007L0002-20241126 (CELLAR), which includes the two amending acts recorded
by CELLAR: Regulation (EU) 2019/1010 (M1, OJ L 170, 25.6.2019, p. 115: reporting, Arts. 21 and
23, deletion of Art. 21(3)) and Decision (EU) 2024/2829 of 23 October 2024 (M2, OJ L, 2024/2829,
6.11.2024: the biennial summary report of Art. 21(2)). CELLAR records no later amending act.

Checked figures and rules:
* Art. 3(9): public authority, points (a) to (c), with the option to exclude bodies acting in a
  judicial or legislative capacity. The wording is that of Art. 2(2) of Directive 2003/4/EC, so
  the classification of `EnvironmentalInformation` is reused.
* Art. 4(1): a spatial data set is covered when (a) it relates to an area where a Member State has
  and/or exercises jurisdictional rights, (b) it is in electronic format, (c) it is held by or on
  behalf of (i) a public authority, produced or received by it or managed or updated by it and
  within its public tasks, or (ii) a third party to whom the network was made available under
  Art. 12, and (d) it relates to one or more themes of Annex I, II or III.
* Art. 4(2): of identical copies only the reference version is covered; Art. 4(3): the related
  spatial data services are covered; Art. 4(4): no new data collection; Art. 4(5): action on data
  sets in which a third party holds intellectual property rights needs its consent; Art. 4(6):
  data sets of the lowest level of government are covered only if national law requires their
  collection or dissemination.
* Annexes I to III: 9, 4 and 21 themes, 34 in all, transcribed with their numbers and titles.
* Art. 5(2): the five metadata elements (a) to (e); Art. 5(4): metadata implementing rules by
  15 May 2008. Art. 6: metadata within two years (Annexes I and II) or five years (Annex III) of
  the adoption of those rules.
* Art. 7(3): conformity with the interoperability implementing rules within two years of their
  adoption for newly collected and extensively restructured data sets, seven years for the
  others still in use. Art. 8(1): Arts. 8(2) to (4) bind the rules for Annex I and II themes;
  Art. 8(2): the five aspects (a) to (e). Art. 9: rules by 15 May 2009 (Annex I) and 15 May 2012
  (Annexes II and III).
* Art. 11(1): the five network services (a) discovery, (b) view, (c) download,
  (d) transformation, (e) invoking spatial data services, easy to use, available to the public
  and accessible via the Internet or other telecommunication means. Art. 11(2): the seven search
  criteria (a) to (g) of discovery services.
* Art. 12: public authorities may link to the network; third parties on request when their data
  sets and services comply with the implementing rules.
* Art. 13(1) first subparagraph: access through discovery services may be limited only for
  international relations, public security or national defence. Second subparagraph: access
  through the services of points (b) to (e) and the e-commerce services may be limited on the
  grounds (a) to (h). Art. 13(2): restrictive interpretation, case-by-case weighing of the public
  interest in access, and no limitation of access to information on emissions into the
  environment under points (a), (d), (f), (g) and (h). Art. 13(3): data protection for (f).
* Art. 14(1): discovery and view services free of charge; Art. 14(2): Member States may allow
  charges for view services where they secure the maintenance of the data sets and services;
  Art. 14(3): view data may be in a form preventing commercial re-use; Art. 14(4): e-commerce
  services where charges are levied for view, download or invoking services.
* Art. 15(2): access to the network services through the INSPIRE geo-portal, own access points
  optional.
* Art. 17: sharing between public authorities of points (a) and (b) of Art. 3(9) (17(1)), no
  practical obstacles at the point of use (17(2)), licences and charges at most the minimum for
  quality and supply plus a reasonable return, none for environmental reporting to Union
  institutions (17(3)), opening to other Member States' authorities and Union institutions
  (17(4)) and, reciprocally and equivalently, to international bodies (17(5)), national
  conditions (17(6)), limitation for the course of justice, public security, national defence or
  international relations (17(7)).
* Art. 21(2) as replaced by Decision 2024/2829: summary report updated, if necessary, no later
  than 31 March every two years from 31 March 2025.
* Art. 23 as replaced by Regulation 2019/1010: Commission evaluation no later than 1 January 2022
  and at least every five years thereafter.
* Art. 24(1): transposition by 15 May 2009. Art. 25: entry into force on the twentieth day
  following publication, so 15 May 2007.

Court of Justice (judgments linked by CELLAR, operative parts read in this run): Commission v
France, C-395/10, 3 February 2011; Commission v Belgium, C-321/10, 17 February 2011; Commission v
Austria, C-548/10, 28 July 2011. Each declares a failure to adopt within the prescribed period
the measures necessary to comply with this Directive (Art. 24(1)). The operative part of C-548/10
as served by CELLAR gives the Directive's number with the title of Directive 2001/42/EC; the
number and the case heading identify this Directive.

Not modelled: purpose and relation to other acts (Arts. 1 and 2, context only), the technical
content of the implementing rules (Arts. 7(1), (2), (4), (5), 8(3), 8(4), 16, 17(8)), Art. 10
(information needed for compliance, cross-border features), coordination (Arts. 18 to 20),
monitoring content (Art. 21(1)) and the content of the report (Art. 21(2)(a) to (e)), the
committee (Art. 22), the overview of the European Environment Agency (Art. 23 first
subparagraph) and Art. 26.

Pending proposals were not checked against their text; none is modelled.

Assumptions:
* Art. 4(1)(c)(i): "falling within the scope of its public tasks" qualifies both limbs (produced
  or received; managed or updated).
* Art. 4(6) applies only to data sets held by or for a public authority at the lowest level of
  government; it is not an extra limb for linked third parties.
* Art. 13(1) second subparagraph refers to "the e-commerce services referred to in
  Article 14(3)"; those services are in Art. 14(4). The reference is read as a reference to the
  e-commerce services of Art. 14(4).
* Art. 13(2): the weighing is a comparison of weights given as inputs; on equal weights access
  prevails (restrictive interpretation). The weighing applies to both subparagraphs of 13(1).
* Art. 13(3) refers to Directive 95/46/EC, read as Regulation (EU) 2016/679 under its
  Art. 94(2); compliance with it is an input.
* Art. 14: the Directive does not require download, transformation or invoking services to be
  free. A charge for a transformation service does not trigger the e-commerce duty of Art. 14(4),
  which lists only points (b), (c) and (e).
* Art. 17(3): a licence or a charge requires that the Member State allowed it; the cost of
  quality and supply and the reasonable return are inputs in cents. The exemption for reporting
  covers data provided to Union institutions and bodies to fulfil environmental reporting
  obligations.
* Art. 17(5): the purpose for international bodies is "tasks", not "public tasks"; one input
  covers both.
* Periods "within two years", "five years" and "seven years" of an adoption are counted in
  calendar months with `Date.addMonths`, the day clamped to the end of the month.
* Art. 23: "at least every five years" means that no more than five years pass between two
  evaluations, and that the last one is not more than five years old on the date of assessment.
-/

namespace EuLaw.Environment.INSPIRE

open EuLaw.Time

/-! ## Arts. 24 and 25: dates -/

/-- Art. 25 and the OJ reference: the Directive was published in OJ L 108 on 25 April 2007. -/
def published : Date := ⟨2007, 4, 25⟩

/-- Art. 25: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 25: the Directive entered into force on 15 May 2007. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2007, 5, 15⟩ := by decide

/-- Art. 24(1): transposition deadline, 15 May 2009. -/
def transpositionDeadline : Date := ⟨2009, 5, 15⟩

/-- Art. 24(1): transposition came two years after entry into force. -/
theorem transposition_after_entryIntoForce : entryIntoForce < transpositionDeadline := by decide

/-! ## Annexes I to III: the spatial data themes -/

/-- Annexes I, II and III. -/
inductive Annex where
  /-- Annex I (Arts. 6(a), 8(1) and 9(a)). -/
  | I
  /-- Annex II (Arts. 6(a), 8(1) and 9(b)). -/
  | II
  /-- Annex III (Arts. 6(b) and 9(b)). -/
  | III
  deriving DecidableEq, Repr

/-- Annexes I, II and III: the 34 spatial data themes. -/
inductive Theme where
  /-- Annex I, 1. -/
  | coordinateReferenceSystems
  /-- Annex I, 2. -/
  | geographicalGridSystems
  /-- Annex I, 3. -/
  | geographicalNames
  /-- Annex I, 4. -/
  | administrativeUnits
  /-- Annex I, 5. -/
  | addresses
  /-- Annex I, 6. -/
  | cadastralParcels
  /-- Annex I, 7. -/
  | transportNetworks
  /-- Annex I, 8. -/
  | hydrography
  /-- Annex I, 9. -/
  | protectedSites
  /-- Annex II, 1. -/
  | elevation
  /-- Annex II, 2. -/
  | landCover
  /-- Annex II, 3. -/
  | orthoimagery
  /-- Annex II, 4. -/
  | geology
  /-- Annex III, 1. -/
  | statisticalUnits
  /-- Annex III, 2. -/
  | buildings
  /-- Annex III, 3. -/
  | soil
  /-- Annex III, 4. -/
  | landUse
  /-- Annex III, 5. -/
  | humanHealthAndSafety
  /-- Annex III, 6. -/
  | utilityAndGovernmentalServices
  /-- Annex III, 7. -/
  | environmentalMonitoringFacilities
  /-- Annex III, 8. -/
  | productionAndIndustrialFacilities
  /-- Annex III, 9. -/
  | agriculturalAndAquacultureFacilities
  /-- Annex III, 10. -/
  | populationDistribution
  /-- Annex III, 11. -/
  | areaManagementZones
  /-- Annex III, 12. -/
  | naturalRiskZones
  /-- Annex III, 13. -/
  | atmosphericConditions
  /-- Annex III, 14. -/
  | meteorologicalFeatures
  /-- Annex III, 15. -/
  | oceanographicFeatures
  /-- Annex III, 16. -/
  | seaRegions
  /-- Annex III, 17. -/
  | bioGeographicalRegions
  /-- Annex III, 18. -/
  | habitatsAndBiotopes
  /-- Annex III, 19. -/
  | speciesDistribution
  /-- Annex III, 20. -/
  | energyResources
  /-- Annex III, 21. -/
  | mineralResources
  deriving DecidableEq, Repr

/-- Annexes I to III: the Annex listing a theme. -/
def Theme.annex : Theme → Annex
  | .coordinateReferenceSystems | .geographicalGridSystems | .geographicalNames
  | .administrativeUnits | .addresses | .cadastralParcels | .transportNetworks | .hydrography
  | .protectedSites => .I
  | .elevation | .landCover | .orthoimagery | .geology => .II
  | _ => .III

/-- Annexes I to III: the number of a theme within its Annex. -/
def Theme.number : Theme → Nat
  | .coordinateReferenceSystems => 1 | .geographicalGridSystems => 2 | .geographicalNames => 3
  | .administrativeUnits => 4 | .addresses => 5 | .cadastralParcels => 6
  | .transportNetworks => 7 | .hydrography => 8 | .protectedSites => 9
  | .elevation => 1 | .landCover => 2 | .orthoimagery => 3 | .geology => 4
  | .statisticalUnits => 1 | .buildings => 2 | .soil => 3 | .landUse => 4
  | .humanHealthAndSafety => 5 | .utilityAndGovernmentalServices => 6
  | .environmentalMonitoringFacilities => 7 | .productionAndIndustrialFacilities => 8
  | .agriculturalAndAquacultureFacilities => 9 | .populationDistribution => 10
  | .areaManagementZones => 11 | .naturalRiskZones => 12 | .atmosphericConditions => 13
  | .meteorologicalFeatures => 14 | .oceanographicFeatures => 15 | .seaRegions => 16
  | .bioGeographicalRegions => 17 | .habitatsAndBiotopes => 18 | .speciesDistribution => 19
  | .energyResources => 20 | .mineralResources => 21

/-- Annexes I to III: the title of a theme as written in the Annex. -/
def Theme.title : Theme → String
  | .coordinateReferenceSystems => "Coordinate reference systems"
  | .geographicalGridSystems => "Geographical grid systems"
  | .geographicalNames => "Geographical names"
  | .administrativeUnits => "Administrative units"
  | .addresses => "Addresses"
  | .cadastralParcels => "Cadastral parcels"
  | .transportNetworks => "Transport networks"
  | .hydrography => "Hydrography"
  | .protectedSites => "Protected sites"
  | .elevation => "Elevation"
  | .landCover => "Land cover"
  | .orthoimagery => "Orthoimagery"
  | .geology => "Geology"
  | .statisticalUnits => "Statistical units"
  | .buildings => "Buildings"
  | .soil => "Soil"
  | .landUse => "Land use"
  | .humanHealthAndSafety => "Human health and safety"
  | .utilityAndGovernmentalServices => "Utility and governmental services"
  | .environmentalMonitoringFacilities => "Environmental monitoring facilities"
  | .productionAndIndustrialFacilities => "Production and industrial facilities"
  | .agriculturalAndAquacultureFacilities => "Agricultural and aquaculture facilities"
  | .populationDistribution => "Population distribution - demography"
  | .areaManagementZones =>
      "Area management/restriction/regulation zones and reporting units"
  | .naturalRiskZones => "Natural risk zones"
  | .atmosphericConditions => "Atmospheric conditions"
  | .meteorologicalFeatures => "Meteorological geographical features"
  | .oceanographicFeatures => "Oceanographic geographical features"
  | .seaRegions => "Sea regions"
  | .bioGeographicalRegions => "Bio-geographical regions"
  | .habitatsAndBiotopes => "Habitats and biotopes"
  | .speciesDistribution => "Species distribution"
  | .energyResources => "Energy resources"
  | .mineralResources => "Mineral resources"

/-- Annexes I to III: all themes in the order of the Annexes. -/
def allThemes : List Theme :=
  [.coordinateReferenceSystems, .geographicalGridSystems, .geographicalNames,
   .administrativeUnits, .addresses, .cadastralParcels, .transportNetworks, .hydrography,
   .protectedSites, .elevation, .landCover, .orthoimagery, .geology, .statisticalUnits,
   .buildings, .soil, .landUse, .humanHealthAndSafety, .utilityAndGovernmentalServices,
   .environmentalMonitoringFacilities, .productionAndIndustrialFacilities,
   .agriculturalAndAquacultureFacilities, .populationDistribution, .areaManagementZones,
   .naturalRiskZones, .atmosphericConditions, .meteorologicalFeatures, .oceanographicFeatures,
   .seaRegions, .bioGeographicalRegions, .habitatsAndBiotopes, .speciesDistribution,
   .energyResources, .mineralResources]

/-- Annexes I to III: every theme is listed. -/
theorem mem_allThemes (t : Theme) : t ∈ allThemes := by cases t <;> decide

/-- Annexes I to III: 34 themes, 9 in Annex I, 4 in Annex II and 21 in Annex III. -/
theorem theme_counts :
    allThemes.length = 34 ∧
    (allThemes.filter (fun t => t.annex == .I)).length = 9 ∧
    (allThemes.filter (fun t => t.annex == .II)).length = 4 ∧
    (allThemes.filter (fun t => t.annex == .III)).length = 21 := by decide

/-- Annexes I to III: within each Annex, the list numbers the themes 1, 2, 3 and so on. -/
theorem theme_numbering (a : Annex) :
    (allThemes.filter (fun t => t.annex == a)).map Theme.number =
      List.range' 1 (allThemes.filter (fun t => t.annex == a)).length := by
  cases a <;> decide


/-! ## Art. 13(1): grounds for limiting public access -/

/-- Art. 13(1) second subparagraph, points (a) to (h): grounds for limiting public access. -/
inductive Ground where
  /-- Art. 13(1)(a): confidentiality of the proceedings of public authorities provided by law. -/
  | a_proceedings
  /-- Art. 13(1)(b): international relations, public security or national defence. -/
  | b_relationsSecurityDefence
  /-- Art. 13(1)(c): course of justice, fair trial, criminal or disciplinary enquiry. -/
  | c_justice
  /-- Art. 13(1)(d): commercial or industrial confidentiality, statistical and tax secrecy. -/
  | d_commercial
  /-- Art. 13(1)(e): intellectual property rights. -/
  | e_intellectualProperty
  /-- Art. 13(1)(f): confidentiality of personal data. -/
  | f_personalData
  /-- Art. 13(1)(g): interests of a person who supplied the information voluntarily. -/
  | g_voluntarySupplier
  /-- Art. 13(1)(h): protection of the environment, such as the location of rare species. -/
  | h_environment
  deriving DecidableEq, Repr

/-- Art. 13(1): all grounds. -/
def allGrounds : List Ground :=
  [.a_proceedings, .b_relationsSecurityDefence, .c_justice, .d_commercial,
   .e_intellectualProperty, .f_personalData, .g_voluntarySupplier, .h_environment]

/-- Arts. 3(9), 13, 14 and 17: the options a Member State takes in transposing the Directive. -/
structure Transposition where
  /-- Art. 3(9) second subparagraph: bodies acting in a judicial or legislative capacity are not
      public authorities. -/
  excludeJudicialLegislative : Bool := false
  /-- Art. 13(1): the grounds the Member State provides for ("may limit"). -/
  limitationGrounds : List Ground := allGrounds
  /-- Art. 14(2): charges for view services allowed. -/
  viewChargesAllowed : Bool := false
  /-- Art. 17(3): public authorities may license, or require payment for, shared data. -/
  sharingChargesAllowed : Bool := false
  /-- Art. 17(7): the Member State uses the option to limit sharing. -/
  sharingLimitationAllowed : Bool := true
  deriving Repr

/-! ## Art. 3(9): public authorities -/

/-- Art. 3(9): a public authority. The definition repeats Art. 2(2) of Directive 2003/4/EC, so the
    classification of that module is reused, with this Directive's own option. -/
def isPublicAuthority (ms : Transposition) (b : EnvironmentalInformation.Body) : Bool :=
  EnvironmentalInformation.isPublicAuthority
    { excludeJudicialLegislative := ms.excludeJudicialLegislative } b

/-- Art. 3(9)(a) and (b): the authorities that take part in data sharing under Art. 17(1). -/
def isAuthorityAOrB (ms : Transposition) (b : EnvironmentalInformation.Body) : Bool :=
  isPublicAuthority ms b &&
    (b.kind == .a_publicAdministration || b.kind == .b_publicAdministrativeFunctions)

/-! ## Art. 4: scope -/

/-- Art. 4(1)(c): who holds the data set (or on whose behalf it is held). -/
inductive Holder where
  /-- Art. 4(1)(c)(i): a body, tested against Art. 3(9). -/
  | body (b : EnvironmentalInformation.Body)
  /-- Art. 4(1)(c)(ii): a third party to whom the network was made available under Art. 12. -/
  | linkedThirdParty
  deriving Repr

/-- Art. 4: the facts of a spatial data set. -/
structure DataSet where
  /-- Art. 4(1)(a): relates to an area where a Member State has and/or exercises jurisdiction. -/
  jurisdiction : Bool
  /-- Art. 4(1)(b): in electronic format. -/
  electronic : Bool
  /-- Art. 4(1)(c): the holder. -/
  holder : Holder
  /-- Art. 4(1)(c)(i): produced or received by the public authority. -/
  producedOrReceived : Bool := false
  /-- Art. 4(1)(c)(i): managed or updated by the public authority. -/
  managedOrUpdated : Bool := false
  /-- Art. 4(1)(c)(i): within the scope of the authority's public tasks. -/
  withinPublicTasks : Bool := false
  /-- Art. 4(1)(d): the Annex themes it relates to. -/
  themes : List Theme
  /-- Art. 4(2): an identical copy, not the reference version. -/
  nonReferenceCopy : Bool := false
  /-- Art. 4(6): held by or for an authority at the lowest level of government. -/
  lowestLevelOfGovernment : Bool := false
  /-- Art. 4(6): national laws or regulations require its collection or dissemination. -/
  lawRequiresCollectionOrDissemination : Bool := false
  deriving Repr

/-- Art. 4(1)(c): the holding condition. -/
def holderQualifies (ms : Transposition) (d : DataSet) : Bool :=
  match d.holder with
  | .body b => isPublicAuthority ms b && (d.producedOrReceived || d.managedOrUpdated) &&
      d.withinPublicTasks
  | .linkedThirdParty => true

/-- Art. 4(6): a lowest-level data set without a legal requirement of collection or
    dissemination is left out. -/
def lowestLevelExcluded (d : DataSet) : Bool :=
  match d.holder with
  | .body _ => d.lowestLevelOfGovernment && !d.lawRequiresCollectionOrDissemination
  | .linkedThirdParty => false

/-- Art. 4: why a data set is not covered. -/
inductive Exclusion where
  /-- Art. 4(1)(a). -/
  | notInJurisdiction
  /-- Art. 4(1)(b). -/
  | notElectronic
  /-- Art. 4(1)(c). -/
  | notHeldByOrForAuthority
  /-- Art. 4(1)(d). -/
  | noAnnexTheme
  /-- Art. 4(2). -/
  | nonReferenceCopy
  /-- Art. 4(6). -/
  | lowestLevelWithoutLaw
  deriving DecidableEq, Repr

/-- Art. 4(1), (2) and (6): the first condition a data set fails, if any. -/
def firstExclusion (ms : Transposition) (d : DataSet) : Option Exclusion :=
  if !d.jurisdiction then some .notInJurisdiction
  else if !d.electronic then some .notElectronic
  else if !holderQualifies ms d then some .notHeldByOrForAuthority
  else if d.themes.isEmpty then some .noAnnexTheme
  else if d.nonReferenceCopy then some .nonReferenceCopy
  else if lowestLevelExcluded d then some .lowestLevelWithoutLaw
  else none

/-- Art. 4(1), (2) and (6): the Directive covers the data set. -/
def inScope (ms : Transposition) (d : DataSet) : Bool :=
  d.jurisdiction && d.electronic && holderQualifies ms d && !d.themes.isEmpty &&
    !d.nonReferenceCopy && !lowestLevelExcluded d

/-- Art. 4: the decision procedure agrees with the conjunction of the conditions. -/
theorem firstExclusion_eq_none_iff (ms : Transposition) (d : DataSet) :
    firstExclusion ms d = none ↔ inScope ms d = true := by
  unfold firstExclusion inScope
  cases d.jurisdiction <;> cases d.electronic <;> cases holderQualifies ms d <;>
    cases d.themes.isEmpty <;> cases d.nonReferenceCopy <;> cases lowestLevelExcluded d <;>
    simp

/-- Art. 4(1)(d): relating to one more theme never takes a data set out of scope. -/
theorem inScope_addTheme (ms : Transposition) (d : DataSet) (t : Theme)
    (h : inScope ms d = true) : inScope ms { d with themes := t :: d.themes } = true := by
  have e1 : holderQualifies ms { d with themes := t :: d.themes } = holderQualifies ms d := rfl
  have e2 : lowestLevelExcluded { d with themes := t :: d.themes } = lowestLevelExcluded d := rfl
  simp only [inScope, e1, e2, Bool.and_eq_true, Bool.not_eq_true'] at h ⊢
  simp_all

/-- Art. 4(1)(b): a paper map is never covered. -/
theorem paper_not_covered (ms : Transposition) (d : DataSet) (h : d.electronic = false) :
    inScope ms d = false := by
  simp [inScope, h]

/-- Art. 4(1)(c)(i): a data set of a private company that is not linked to the network is not
    covered, whatever its theme. -/
theorem private_not_covered (ms : Transposition) (d : DataSet)
    (h : d.holder = .body { kind := .other }) : inScope ms d = false := by
  simp [inScope, holderQualifies, h, isPublicAuthority, EnvironmentalInformation.isPublicAuthority]

/-- Art. 4(4): the Directive does not require the collection of new spatial data. -/
def requiresNewCollection : Bool := false

/-- Art. 4(3): spatial data services relating to the data of a covered data set are covered. -/
def serviceCovered (ms : Transposition) (d : DataSet) : Bool := inScope ms d

/-- Art. 4(5): action on a covered data set in which a third party holds intellectual property
    rights requires that third party's consent. -/
def mayTakeAction (thirdPartyIP consent : Bool) : Bool := !thirdPartyIP || consent

/-! ## Arts. 5 to 9: metadata, interoperability and the implementing rules timetable -/

/-- Art. 5(2)(a) to (e): the information metadata must include. -/
inductive MetadataElement where
  /-- Art. 5(2)(a): conformity with the implementing rules of Art. 7(1). -/
  | a_conformity
  /-- Art. 5(2)(b): conditions of access and use and, where applicable, fees. -/
  | b_conditionsAndFees
  /-- Art. 5(2)(c): quality and validity. -/
  | c_qualityValidity
  /-- Art. 5(2)(d): the responsible public authorities. -/
  | d_responsibleAuthorities
  /-- Art. 5(2)(e): limitations on public access and their reasons (Art. 13). -/
  | e_accessLimitations
  deriving DecidableEq, Repr

/-- Art. 5(2): all metadata elements. -/
def allMetadataElements : List MetadataElement :=
  [.a_conformity, .b_conditionsAndFees, .c_qualityValidity, .d_responsibleAuthorities,
   .e_accessLimitations]

/-- Art. 5(2): the metadata include every required element. -/
def metadataComplete (present : List MetadataElement) : Bool :=
  allMetadataElements.all present.contains

/-- Art. 5(4): metadata implementing rules to be adopted by 15 May 2008. -/
def metadataRulesDeadline : Date := ⟨2008, 5, 15⟩

/-- Art. 6(a) and (b): months after the adoption of the metadata rules within which metadata
    must be created: 24 for Annexes I and II, 60 for Annex III. -/
def metadataMonths : Annex → Nat
  | .I | .II => 24
  | .III => 60

/-- Art. 6: deadline for creating metadata, from the adoption date of the Art. 5(4) rules. -/
def metadataDeadline (rulesAdopted : Date) (a : Annex) : Date :=
  rulesAdopted.addMonths (metadataMonths a)

/-- Art. 9(a) and (b): interoperability implementing rules by 15 May 2009 (Annex I) and
    15 May 2012 (Annexes II and III). -/
def interoperabilityRulesDeadline : Annex → Date
  | .I => ⟨2009, 5, 15⟩
  | .II | .III => ⟨2012, 5, 15⟩

/-- Arts. 5(4) and 9: the metadata rules come first, then Annex I, then Annexes II and III. -/
theorem rules_timetable_order :
    metadataRulesDeadline < interoperabilityRulesDeadline .I ∧
    interoperabilityRulesDeadline .I < interoperabilityRulesDeadline .II ∧
    interoperabilityRulesDeadline .II = interoperabilityRulesDeadline .III := by decide

/-- Art. 7(3): months after the adoption of the interoperability rules within which data sets
    must conform: 24 for new or extensively restructured data sets, 84 for the others. -/
def conformityMonths (newOrRestructured : Bool) : Nat := if newOrRestructured then 24 else 84

/-- Art. 7(3): conformity deadline from the adoption date of the Art. 7(1) rules. -/
def conformityDeadline (rulesAdopted : Date) (newOrRestructured : Bool) : Date :=
  rulesAdopted.addMonths (conformityMonths newOrRestructured)

/-- Helper for Arts. 6 and 7(3): more months give a strictly larger key. -/
theorem addMonths_key_lt (d : Date) {a b : Nat} (h : a < b) :
    (d.addMonths a).key < (d.addMonths b).key := by
  have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + a) / 12)
    ((d.year * 12 + (d.month - 1) + a) % 12 + 1)
  have h2 := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12)
    ((d.year * 12 + (d.month - 1) + a) % 12 + 1))
  simp only [Date.addMonths, Date.key]
  omega

/-- Helper for Arts. 6 and 7(3): more months give a strictly later date. -/
theorem addMonths_lt (d : Date) (hd : d.Valid) {a b : Nat} (h : a < b) :
    d.addMonths a < d.addMonths b :=
  Date.toDays_lt_of_key_lt (Date.addMonths_valid hd a) (Date.addMonths_valid hd b)
    (addMonths_key_lt d h)

/-- Art. 6: metadata for Annex I and II themes are due before those for Annex III. -/
theorem metadata_annexIII_later (d : Date) (hd : d.Valid) (a : Annex) (ha : a ≠ .III) :
    metadataDeadline d a < metadataDeadline d .III := by
  cases a with
  | III => exact absurd rfl ha
  | _ => exact addMonths_lt d hd (by decide)

/-- Art. 6: the metadata deadline is never before the adoption of the rules. -/
theorem adoption_le_metadataDeadline (d : Date) (hd : d.Valid) (a : Annex) :
    d ≤ metadataDeadline d a :=
  Date.toDays_le_addMonths hd _

/-- Art. 7(3): new or extensively restructured data sets must conform before the others. -/
theorem conformity_new_first (d : Date) (hd : d.Valid) :
    conformityDeadline d true < conformityDeadline d false :=
  addMonths_lt d hd (by decide)

/-- Art. 8(1): Arts. 8(2) to (4) bind the implementing rules for Annex I and II themes. -/
def article8Applies (t : Theme) : Bool := t.annex != .III

/-- Art. 8(2)(a) to (e): aspects the implementing rules must address for Annex I and II. -/
inductive Article8Aspect where
  /-- Art. 8(2)(a): unique identification of spatial objects. -/
  | a_identifiers
  /-- Art. 8(2)(b): relationships between spatial objects. -/
  | b_relationships
  /-- Art. 8(2)(c): key attributes and multilingual thesauri. -/
  | c_keyAttributes
  /-- Art. 8(2)(d): temporal dimension. -/
  | d_temporal
  /-- Art. 8(2)(e): updates. -/
  | e_updates
  deriving DecidableEq, Repr

/-- Art. 8(2): all aspects. -/
def allArticle8Aspects : List Article8Aspect :=
  [.a_identifiers, .b_relationships, .c_keyAttributes, .d_temporal, .e_updates]

/-- Arts. 8(1) and 8(2): the rules for a theme address the required aspects. -/
def article8Satisfied (t : Theme) (addressed : List Article8Aspect) : Bool :=
  !article8Applies t || allArticle8Aspects.all addressed.contains

/-! ## Arts. 11, 12 and 15: network services -/

/-- Art. 11(1)(a) to (e): the network services. -/
inductive Service where
  /-- Art. 11(1)(a): discovery services. -/
  | discovery
  /-- Art. 11(1)(b): view services. -/
  | view
  /-- Art. 11(1)(c): download services. -/
  | download
  /-- Art. 11(1)(d): transformation services. -/
  | transformation
  /-- Art. 11(1)(e): services allowing spatial data services to be invoked. -/
  | invoke
  deriving DecidableEq, Repr

/-- Art. 11(1): all network services. -/
def allServices : List Service := [.discovery, .view, .download, .transformation, .invoke]

/-- Art. 11(2)(a) to (g): the minimum search criteria of discovery services. -/
inductive SearchCriterion where
  /-- Art. 11(2)(a): keywords. -/
  | a_keywords
  /-- Art. 11(2)(b): classification of spatial data and services. -/
  | b_classification
  /-- Art. 11(2)(c): quality and validity. -/
  | c_qualityValidity
  /-- Art. 11(2)(d): degree of conformity with the implementing rules. -/
  | d_conformity
  /-- Art. 11(2)(e): geographical location. -/
  | e_location
  /-- Art. 11(2)(f): conditions of access and use. -/
  | f_conditions
  /-- Art. 11(2)(g): the responsible public authorities. -/
  | g_responsibleAuthorities
  deriving DecidableEq, Repr

/-- Art. 11(2): all search criteria. -/
def allSearchCriteria : List SearchCriterion :=
  [.a_keywords, .b_classification, .c_qualityValidity, .d_conformity, .e_location,
   .f_conditions, .g_responsibleAuthorities]

/-- Arts. 11 and 15: a Member State's network as operated. -/
structure Network where
  /-- Art. 11(1): the services established. -/
  services : List Service
  /-- Art. 11(2): the search criteria implemented in the discovery service. -/
  searchCriteria : List SearchCriterion
  /-- Art. 11(1) last subparagraph: easy to use. -/
  easyToUse : Bool := true
  /-- Art. 11(1) last subparagraph: available to the public. -/
  availableToPublic : Bool := true
  /-- Art. 11(1) last subparagraph: accessible via the Internet or other telecommunication. -/
  accessibleOnline : Bool := true
  /-- Art. 15(2): access provided through the INSPIRE geo-portal. -/
  viaGeoportal : Bool := true
  /-- Art. 15(2): own access points (optional). -/
  ownAccessPoints : Bool := false
  deriving Repr

/-- Arts. 11(1), 11(2) and 15(2): the network complies. -/
def Network.compliant (n : Network) : Bool :=
  allServices.all n.services.contains && allSearchCriteria.all n.searchCriteria.contains &&
    n.easyToUse && n.availableToPublic && n.accessibleOnline && n.viaGeoportal

/-- Art. 15(2): own access points are optional and do not affect compliance. -/
theorem ownAccessPoints_optional (n : Network) (b : Bool) :
    ({ n with ownAccessPoints := b } : Network).compliant = n.compliant := rfl

/-- Art. 12: who asks to link data sets and services to the network. -/
inductive Linker where
  /-- Art. 12 first sentence: a public authority. -/
  | publicAuthority
  /-- Art. 12 second sentence: a third party, on request, whose data sets and services comply
      with the implementing rules. -/
  | thirdParty (requested compliesWithRules : Bool)
  deriving DecidableEq, Repr

/-- Art. 12: the technical possibility to link must be given. -/
def linkingAvailable : Linker → Bool
  | .publicAuthority => true
  | .thirdParty r c => r && c

/-! ## Art. 13: limitations on public access -/

/-- Art. 13(1): the channel through which public access is limited. -/
inductive Channel where
  /-- Art. 13(1): a network service of Art. 11(1). -/
  | service (s : Service)
  /-- Art. 13(1) second subparagraph: the e-commerce services (Art. 14(4), see the
      assumptions). -/
  | eCommerce
  deriving DecidableEq, Repr

/-- Art. 13(1): the grounds that may be invoked for a channel: for discovery services only
    international relations, public security or national defence (first subparagraph); for the
    services of points (b) to (e) and e-commerce, all of (a) to (h) (second subparagraph). -/
def Ground.availableFor (g : Ground) : Channel → Bool
  | .service .discovery => g == .b_relationsSecurityDefence
  | _ => true

/-- Art. 13(2) last sentence: grounds that cannot limit access to information on emissions into
    the environment. -/
def Ground.emissionsOverridden : Ground → Bool
  | .a_proceedings | .d_commercial | .f_personalData | .g_voluntarySupplier
  | .h_environment => true
  | _ => false

/-- Art. 13(1) and Art. 4(2) of Directive 2003/4/EC: the grounds are the same, in the same
    order. -/
def Ground.toDir2003_4 : Ground → EnvironmentalInformation.Ground
  | .a_proceedings => .g2a_proceedings
  | .b_relationsSecurityDefence => .g2b_securityDefence
  | .c_justice => .g2c_justice
  | .d_commercial => .g2d_commercial
  | .e_intellectualProperty => .g2e_intellectualProperty
  | .f_personalData => .g2f_personalData
  | .g_voluntarySupplier => .g2g_voluntarySupplier
  | .h_environment => .g2h_environment

/-- Art. 13(2): the emissions rule excludes the same grounds as Art. 4(2) last subparagraph of
    Directive 2003/4/EC. -/
theorem emissions_rule_as_in_2003_4 (g : Ground) :
    g.emissionsOverridden = g.toDir2003_4.emissionsOverridden := by
  cases g <;> rfl

/-- Art. 13(1) and (2): a ground invoked to limit access. -/
structure Claim where
  /-- The ground relied on. -/
  ground : Ground
  /-- Art. 13(1): access "would adversely affect" the interest. -/
  adverseEffect : Bool
  /-- Art. 13(2): weight of the interest served by limiting or conditioning access. -/
  interestInLimiting : Nat := 0
  /-- Art. 13(2): weight of the public interest served by access. -/
  publicInterestInAccess : Nat := 0
  /-- Art. 13(3): for ground (f), the data protection rules are complied with. -/
  dataProtectionComplied : Bool := true
  deriving Repr

/-- Art. 13(1) to (3): a limitation of public access through a channel is lawful: the Member
    State provides for the ground, the ground is available for the channel, access would
    adversely affect the interest, the emissions rule does not exclude it, the weighing favours
    the limitation and, for ground (f), data protection law is complied with. -/
def limitationLawful (ms : Transposition) (ch : Channel) (onEmissions : Bool) (c : Claim) :
    Bool :=
  ms.limitationGrounds.contains c.ground && c.ground.availableFor ch && c.adverseEffect &&
    !(onEmissions && c.ground.emissionsOverridden) &&
    decide (c.publicInterestInAccess < c.interestInLimiting) &&
    (c.ground != .f_personalData || c.dataProtectionComplied)

/-- Arts. 11(1) and 13: public access through a channel remains open unless a claim succeeds. -/
def publicAccess (ms : Transposition) (ch : Channel) (onEmissions : Bool) (cs : List Claim) :
    Bool :=
  !cs.any (limitationLawful ms ch onEmissions)

/-- Art. 13(1) first subparagraph: access through discovery services can only be limited for
    international relations, public security or national defence. -/
theorem discovery_only_security (ms : Transposition) (e : Bool) (c : Claim)
    (h : limitationLawful ms (.service .discovery) e c = true) :
    c.ground = .b_relationsSecurityDefence := by
  cases hg : c.ground <;> simp_all [limitationLawful, Ground.availableFor]

/-- Art. 13(1), counterexample to a uniform regime: intellectual property can limit access
    through a view service but not through a discovery service. -/
theorem ip_view_but_not_discovery :
    limitationLawful {} (.service .view) false ⟨.e_intellectualProperty, true, 5, 1, true⟩ = true ∧
    limitationLawful {} (.service .discovery) false
      ⟨.e_intellectualProperty, true, 5, 1, true⟩ = false := by decide

/-- Art. 13(2) last sentence: access to information on emissions cannot be limited under
    points (a), (d), (f), (g) and (h). -/
theorem emissions_override (ms : Transposition) (ch : Channel) (c : Claim)
    (h : c.ground.emissionsOverridden = true) : limitationLawful ms ch true c = false := by
  simp [limitationLawful, h]

/-- Art. 13(2) last sentence, counterexample: public security (point (b)) and intellectual
    property (point (e)) remain available for emissions information. -/
theorem emissions_security_ip_still_apply :
    limitationLawful {} (.service .download) true ⟨.b_relationsSecurityDefence, true, 5, 1, true⟩
      = true ∧
    limitationLawful {} (.service .download) true ⟨.e_intellectualProperty, true, 5, 1, true⟩
      = true := by decide

/-- Art. 13(2): when the public interest in access weighs at least as much, the limitation
    fails. -/
theorem weighing_access_prevails (ms : Transposition) (ch : Channel) (e : Bool) (c : Claim)
    (h : c.interestInLimiting ≤ c.publicInterestInAccess) :
    limitationLawful ms ch e c = false := by
  unfold limitationLawful
  rw [decide_eq_false (by omega : ¬ c.publicInterestInAccess < c.interestInLimiting)]
  simp

/-- Art. 13(1): a ground not provided for by the Member State cannot be invoked. -/
theorem not_transposed (ms : Transposition) (ch : Channel) (e : Bool) (c : Claim)
    (h : ms.limitationGrounds.contains c.ground = false) :
    limitationLawful ms ch e c = false := by
  unfold limitationLawful
  rw [h]
  simp

/-- Art. 13: adding a claim never widens access. -/
theorem publicAccess_cons (ms : Transposition) (ch : Channel) (e : Bool) (c : Claim)
    (cs : List Claim) (h : publicAccess ms ch e (c :: cs) = true) :
    publicAccess ms ch e cs = true := by
  simp only [publicAccess, List.any_cons, Bool.not_or, Bool.and_eq_true] at h
  exact h.2

/-- Arts. 5(2)(e) and 13: metadata must state the limitation and its reasons when access is
    limited. -/
def limitationMetadataOk (limited reasonsInMetadata : Bool) : Bool := !limited || reasonsInMetadata

/-! ## Art. 14: charges -/

/-- Art. 14(1) and (2): a public authority may charge for a service. Discovery is always free;
    view is free unless the Member State allows charges that secure the maintenance of the data
    sets and services; Art. 14 sets no rule of gratuity for the other services. -/
def mayCharge (ms : Transposition) (securesMaintenance : Bool) : Service → Bool
  | .discovery => false
  | .view => ms.viewChargesAllowed && securesMaintenance
  | .download | .transformation | .invoke => true

/-- Art. 14(4): e-commerce services must be available where charges are levied for view,
    download or invoking services. -/
def eCommerceRequired (s : Service) (charged : Bool) : Bool :=
  charged && (s == .view || s == .download || s == .invoke)

/-- Art. 14(3): data made available through view services may be in a form preventing
    commercial re-use; this Article grants no such permission for the other services. -/
def mayPreventCommercialReuse : Service → Bool
  | .view => true
  | _ => false

/-- Art. 14(1): discovery services are always free of charge. -/
theorem discovery_free (ms : Transposition) (m : Bool) : mayCharge ms m .discovery = false := rfl

/-- Art. 14(1) and (2): without the Member State's option, view services are free. -/
theorem view_free_by_default (ms : Transposition) (m : Bool) (h : ms.viewChargesAllowed = false) :
    mayCharge ms m .view = false := by
  simp [mayCharge, h]

/-- Art. 14(2): even where allowed, a view charge must secure maintenance. -/
theorem view_charge_needs_maintenance (ms : Transposition) :
    mayCharge ms false .view = false := by
  simp [mayCharge]

/-- Art. 14(4), literal gap: a charge for a transformation service does not trigger the
    e-commerce duty. -/
theorem transformation_no_eCommerce : eCommerceRequired .transformation true = false := rfl

/-- Art. 14(4): a charged view service needs e-commerce services. -/
theorem charged_view_needs_eCommerce : eCommerceRequired .view true = true := rfl

/-! ## Art. 17: data sharing between public authorities -/

/-- Art. 17(1), (4) and (5): who asks for spatial data sets and services. -/
inductive Requester where
  /-- Art. 17(1): a body of the same Member State, tested against Art. 3(9). -/
  | ownBody (b : EnvironmentalInformation.Body)
  /-- Art. 17(4): a body of another Member State, tested against Art. 3(9). -/
  | otherMemberStateBody (b : EnvironmentalInformation.Body)
  /-- Art. 17(4): an institution or body of the Union. -/
  | unionInstitution
  /-- Art. 17(5): a body established by an international agreement to which the Union and the
      Member States are parties, with the reciprocity condition. -/
  | internationalBody (reciprocalAndEquivalent : Bool)
  /-- A third party (Art. 3(10)): not a beneficiary of Art. 17. -/
  | thirdParty
  deriving Repr

/-- Art. 17(7): the grounds on which sharing may be limited. -/
inductive SharingGround where
  /-- Art. 17(7): the course of justice. -/
  | courseOfJustice
  /-- Art. 17(7): public security. -/
  | publicSecurity
  /-- Art. 17(7): national defence. -/
  | nationalDefence
  /-- Art. 17(7): international relations. -/
  | internationalRelations
  deriving DecidableEq, Repr

/-- Art. 17(7) compared with Art. 13(1): each sharing ground is also a ground for limiting public
    access. -/
def SharingGround.toArt13 : SharingGround → Ground
  | .courseOfJustice => .c_justice
  | _ => .b_relationsSecurityDefence

/-- Art. 17(7): only points (b) and (c) of Art. 13(1) have a counterpart; commercial
    confidentiality, intellectual property, personal data, voluntary suppliers and environmental
    protection limit public access but not sharing between authorities. -/
theorem sharing_grounds_narrower (g : SharingGround) :
    g.toArt13 = .c_justice ∨ g.toArt13 = .b_relationsSecurityDefence := by
  cases g <;> simp [SharingGround.toArt13]

/-- Art. 17: a request to share spatial data sets and services. -/
structure SharingRequest where
  /-- Art. 17(1), (4), (5): the requester. -/
  requester : Requester
  /-- Art. 17(1), (4), (5): for (public) tasks that may have an impact on the environment. -/
  environmentalTask : Bool
  /-- Art. 17(3) last sentence: provided to a Union institution or body to fulfil reporting
      obligations under Union environmental law. -/
  unionEnvironmentalReporting : Bool := false
  /-- Art. 17(7): a ground invoked to limit sharing, if any. -/
  limitation : Option SharingGround := none
  /-- Art. 17(7): sharing would compromise that interest. -/
  limitationEstablished : Bool := false
  deriving Repr

/-- Art. 17(1), (4) and (5): the requester benefits from the sharing arrangements. -/
def Requester.entitled (ms : Transposition) : Requester → Bool
  | .ownBody b | .otherMemberStateBody b => isAuthorityAOrB ms b
  | .unionInstitution => true
  | .internationalBody r => r
  | .thirdParty => false

/-- Art. 17(7): the sharing limitation applies. -/
def SharingRequest.limited (ms : Transposition) (r : SharingRequest) : Bool :=
  ms.sharingLimitationAllowed && r.limitation.isSome && r.limitationEstablished

/-- Art. 17(1), (4), (5) and (7): the arrangements must give the requester access. -/
def sharingRequired (ms : Transposition) (r : SharingRequest) : Bool :=
  r.requester.entitled ms && r.environmentalTask && !r.limited ms

/-- Art. 17(1): authorities of point (c) of Art. 3(9) are not beneficiaries. -/
theorem pointC_not_entitled (ms : Transposition) (r : SharingRequest)
    (h : r.requester = .ownBody { kind := .c_underControl }) :
    sharingRequired ms r = false := by
  simp [sharingRequired, Requester.entitled, h, isAuthorityAOrB]

/-- Art. 17(5): an international body without reciprocity is not entitled. -/
theorem international_needs_reciprocity (ms : Transposition) (r : SharingRequest)
    (h : r.requester = .internationalBody false) : sharingRequired ms r = false := by
  simp [sharingRequired, Requester.entitled, h]

/-- Art. 17(3): a charge for shared data, in cents. -/
structure SharingCharge where
  /-- The amount charged. -/
  amountCents : Nat
  /-- Art. 17(3): the minimum required to ensure the necessary quality and supply. -/
  qualityAndSupplyCents : Nat
  /-- Art. 17(3): a reasonable return on investment. -/
  reasonableReturnCents : Nat
  deriving Repr

/-- Art. 17(3): a charge is lawful: no charge is always lawful; otherwise the Member State must
    allow charging, the data must not be supplied to a Union institution for environmental
    reporting, and the charge must not exceed quality and supply plus a reasonable return. -/
def chargeLawful (ms : Transposition) (r : SharingRequest) (c : SharingCharge) : Bool :=
  c.amountCents == 0 ||
    (ms.sharingChargesAllowed && !r.unionEnvironmentalReporting &&
      decide (c.amountCents ≤ c.qualityAndSupplyCents + c.reasonableReturnCents))

/-- Art. 17(3) last sentence: data for environmental reporting to the Union are free. -/
theorem reporting_free (ms : Transposition) (r : SharingRequest) (c : SharingCharge)
    (hr : r.unionEnvironmentalReporting = true) (h : chargeLawful ms r c = true) :
    c.amountCents = 0 := by
  simpa [chargeLawful, hr] using h

/-- Art. 17(3): lowering a lawful charge keeps it lawful. -/
theorem chargeLawful_mono (ms : Transposition) (r : SharingRequest) (c : SharingCharge) (k : Nat)
    (hk : k ≤ c.amountCents) (h : chargeLawful ms r c = true) :
    chargeLawful ms r { c with amountCents := k } = true := by
  simp only [chargeLawful, Bool.or_eq_true, beq_iff_eq, Bool.and_eq_true, Bool.not_eq_true',
    decide_eq_true_eq] at h ⊢
  rcases h with h | ⟨⟨h1, h2⟩, h3⟩
  · left; omega
  · by_cases hz : k = 0
    · left; exact hz
    · right; exact ⟨⟨h1, h2⟩, by omega⟩

/-- Art. 17(3): without the Member State's option, no charge may be made. -/
theorem no_charge_without_option (ms : Transposition) (r : SharingRequest) (c : SharingCharge)
    (h0 : ms.sharingChargesAllowed = false) (h : chargeLawful ms r c = true) :
    c.amountCents = 0 := by
  simpa [chargeLawful, h0] using h

/-! ## Arts. 21 and 23: reporting and evaluation -/

/-- Art. 21(2) as replaced by Decision 2024/2829: the `n`-th summary report update (from 0) is
    due by 31 March of 2025 + 2n. -/
def reportDeadline (n : Nat) : Date := ⟨2025 + 2 * n, 3, 31⟩

/-- Helper for Art. 21(2): every report deadline is a valid date. -/
theorem reportDeadline_valid (n : Nat) : (reportDeadline n).Valid := by
  show 1 ≤ 2025 + 2 * n ∧ 1 ≤ 3 ∧ 3 ≤ 12 ∧ 1 ≤ 31 ∧ 31 ≤ daysInMonth (2025 + 2 * n) 3
  refine ⟨by omega, by decide, by decide, by decide, ?_⟩
  simp [daysInMonth]

/-- Art. 21(2): the report deadlines are strictly increasing. -/
theorem reportDeadline_lt (n : Nat) : reportDeadline n < reportDeadline (n + 1) :=
  Date.toDays_lt_of_key_lt (reportDeadline_valid n) (reportDeadline_valid (n + 1))
    (by simp only [reportDeadline, Date.key]; omega)

/-- Art. 23 as replaced by Regulation 2019/1010: first evaluation no later than 1 January 2022. -/
def firstEvaluationDeadline : Date := ⟨2022, 1, 1⟩

/-- Helper for Art. 23: consecutive evaluations are in order and at most five years apart, and
    the last is at most five years old on `asOf`. -/
def evaluationGapsOk (asOf : Date) : Date → List Date → Bool
  | prev, [] => decide (asOf ≤ prev.addMonths 60)
  | prev, d :: rest => decide (prev ≤ d) && decide (d ≤ prev.addMonths 60) &&
      evaluationGapsOk asOf d rest

/-- Art. 23: the Commission's evaluations (in order) comply on the date `asOf`. -/
def evaluationsCompliant (asOf : Date) : List Date → Bool
  | [] => decide (asOf ≤ firstEvaluationDeadline)
  | d :: rest => decide (d ≤ firstEvaluationDeadline) && evaluationGapsOk asOf d rest

/-- Art. 26 of 32007L0002: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art26Addressees : List String := ["Member States"]

end EuLaw.Environment.INSPIRE

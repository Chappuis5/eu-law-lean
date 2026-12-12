import EuLawLean.Time.Calendar
import EuLawLean.InternalMarket.Accreditation

/-!
# Directive 2000/14/EC on noise emission in the environment by equipment for use outdoors

Source: consolidated version 02000L0014-20260530 (CELLAR,
<http://publications.europa.eu/resource/celex/02000L0014-20260530>), ELI
<http://data.europa.eu/eli/dir/2000/14/oj>, OJ L 162, 3.7.2000, p. 1. The consolidation includes
every amending act recorded by CELLAR: Directive 2005/88/EC (M1, which replaced the Art. 12
table, deleted Art. 20(3) and set the first report date; corrigendum C1, OJ L 165, 17.6.2006,
p. 35, which corrects the last generator row), Regulation (EC) No 219/2009 (M2), Regulation (EU)
2019/1243 (M3, delegated acts, Arts. 18, 18a and 18b), Commission Delegated Regulation (EU)
2024/1208 (M4, Annexes III and IV; corrigendum C2), Directive (EU) 2024/2839 (M5, reporting:
deletion of Art. 16, Art. 19(b) and Art. 20(1)(a)) and Directive (EU) 2024/2749 (M6, emergency
procedures, Arts. 3(g), 3(h) and 17a to 17d). No amending act dated after the consolidation is
recorded. Pending proposals were not checked against their text; none is modelled.

Checked figures and rules:
* Art. 2(1): the Directive covers the equipment listed in Arts. 12 and 13 and defined in
  Annex I, placed on the market or put into service as an entire unit; non-powered attachments
  sold separately are excluded except hand-held concrete-breakers and picks and hydraulic
  hammers. Art. 2(2): transport equipment and equipment for military, police and emergency
  services are excluded.
* Art. 3(e) and (f): the measured level and the guaranteed level, which includes the
  uncertainties due to production variation and measurement.
* Art. 4: placing on the market only after the noise requirements are met, the Art. 14
  procedure is completed, the CE marking and the guaranteed sound power level are affixed and an
  EC declaration of conformity accompanies the equipment; Art. 4(2): the person placing on the
  market bears the obligations when neither the manufacturer nor an authorised representative is
  established in the Union.
* Arts. 5(1), 6 and 7: free movement and presumption of conformity for equipment bearing the CE
  marking and the guaranteed level indication with a declaration; Art. 6(2): showing
  non-conforming equipment at trade fairs with a visible sign.
* Art. 8 and Annex II: the eleven particulars of the declaration; Art. 8(3) and Annexes V(2),
  VI(2) and VIII(5): ten years' retention from the last manufacture.
* Arts. 9 and 10: corrective measures; a Member State restricts or withdraws at once when the
  Art. 12 limits are exceeded (9(2)(a)), otherwise only when non-compliance persists despite the
  measures of 9(1) (9(2)(b)); restrictive measures state reasons and remedies.
* Art. 11 and Annex IV: the CE marking (at least 5 mm, reusing the general rules of
  Regulation (EC) No 765/2008, `Accreditation.CEAffixing`) accompanied by the single-number
  guaranteed sound power level with the sign LWA and the pictogram; the indication "should, if
  possible" be at least 40 mm high (a recommendation, not a condition); misleading markings are
  prohibited.
* Art. 12: the 22 types subject to noise limits and the table of permissible sound power levels,
  Stage I from 3 January 2002 and Stage II from 3 January 2006, all nine rows and every column,
  with footnote (2) (Stage II figures merely indicative for listed types: the Stage I figures
  continue to apply), footnote (3) (single-engine mobile cranes keep Stage I until
  3 January 2008) and the rounding rule (below 0.5 down, from 0.5 up).
* Art. 13: the 41 types subject to noise marking only; together with Art. 12 they cover all 57
  items of Annex I, six of which (items 3, 8, 12, 36, 41 and 45) are split between the two
  Articles.
* Art. 14: Art. 12 equipment goes through Annex VI (internal control with assessment of technical
  documentation and periodical checking), Annex VII (unit verification) or Annex VIII (full
  quality assurance), all with a notified body; Art. 13 equipment through Annex V (internal
  control of production); Art. 14(3): information on reasoned request.
* Annex VI(5) and (6): the notified body report before the CE marking, checks at least once
  every three years, noise tests in the first variant only if the checks are unsatisfactory.
  Annex VII(4) and (5): certificate, reasons for refusal, ten years' retention from placing.
  Annex VIII(3.3): assessment visit, an auditor with experience, presumption for EN ISO 9001.
* Art. 15 and Annex IX: appointment of notified bodies meeting the minimum criteria (no duty to
  appoint), withdrawal of the notification of a body that no longer meets them.
* Art. 16 (collection of noise data) was deleted by Directive (EU) 2024/2839; it is not modelled.
* Art. 17: national rules on use in sensitive areas and working hours; operator protection rules
  that do not require unspecified modifications.
* Arts. 17a to 17c (Directive 2024/2749): emergency procedures apply only with the implementing
  act of Art. 28 of Regulation (EU) 2024/2747, for equipment designated as crisis-relevant and
  during the emergency mode; prioritisation by notified bodies; national authorisation of Art. 12
  equipment without notified body, valid until at most the last day of the emergency mode, only
  in the authorising and recognising Member States unless extended by an implementing act;
  no CE marking (17c(7)), also after the emergency mode (17a(3)).
* Arts. 18a and 18b: delegated acts on Annex III, five-year periods from 26 July 2019, report nine
  months and opposition three months before the end of each period, two-month objection period
  extendable by two months. Annex III (as amended by 2024/1208): where the current and the
  pre-22 May 2025 measurement methods give different conformity results for Art. 12 equipment,
  the earlier method is used.
* Art. 20(1): Commission report by 3 January 2007 and every four years thereafter.
* Art. 21: repeal of nine directives on 3 January 2002; their certificates and measurements may
  be used in the technical documentation.
* Art. 22: transposition by 3 July 2001 (Greece failed to comply: Case C-352/02, operative
  point 1, read on CELLAR), application from 3 January 2002, optional use from 3 July 2001,
  Stage II from 3 January 2006. Art. 23: entry into force on publication, 3 July 2000.

Differences from the figures given with the task: Stage I applies from 3 January 2002 (only
Stage II from 3 January 2006); no row of the table reads "85 + 2 lg P": the 2 lg P formula is the
compressor row (97 + 2 lg P, Stage II 95 + 2 lg P), and 85 + 11 lg P is the Stage I wheeled-
machine row; Art. 16 on data sent to the Member States and the Commission no longer exists.

Not modelled: the noise test codes of Annex III, the Annex I definitions beyond the facts needed
to classify, Art. 17d, the committee (Arts. 18 and 19), and the content of the Annex X certificate.

Assumptions:
* Power, mass and width are inputs in thousandths of the unit of the table (watts for kW, grams
  for kg) and millimetres for the cutting width; power must be positive for the logarithmic
  formulas. A level is computed exactly, without logarithms, as the largest integer `L` with
  `10^(2L) * 1000^(2k) <= 10^(2c+1) * x^(2k)` (see `fits`), capped at 200 dB.
* Footnote (2) makes a Stage II figure indicative only where the cell carries the footnote and the
  equipment is in the footnote list (so a lawnmower with a cutting width of 50 to 70 cm has a
  definitive Stage II figure of 98 dB). No amendment has set definitive figures, so the Stage I
  figures apply to those cells.
* Footnote (3): "until 3 January 2008. After that date" is read as Stage I up to and including
  3 January 2008.
* The lawnmower exclusion of Art. 12 ("agricultural and forestry equipment, and multi-purpose
  devices, the main motorised component of which has an installed power of more than 20 kW") is
  read with the power condition qualifying both. Excluded lawnmowers are not in Art. 13 either,
  so they are not covered.
* The 400 kW limit for power generators is read on the electric power Pel used in the table.
* Equipment above the power ceilings of Art. 12 (compressors 350 kW, earth-moving machines
  500 kW, motor hoes 3 kW) and not listed in Art. 13 is not covered.
* Art. 14(2) is read literally: Art. 13 equipment uses Annex V.
* Placing before 3 January 2002 is outside the model (the repealed directives applied).
* Qualitative findings (plausibility, competence, independence) are Boolean inputs.
-/

namespace EuLaw.Environment.OutdoorNoise

open EuLaw.Time EuLaw.InternalMarket

/-! ## Dates -/

/-- Art. 23: publication in OJ L 162, 3.7.2000. -/
def published : Date := ⟨2000, 7, 3⟩

/-- Art. 23: entry into force on the day of publication. -/
def entryIntoForce : Date := published

/-- Art. 22(1): transposition deadline. Case C-352/02 Commission v Greece, operative point 1:
    Greece failed to fulfil its obligations under Art. 22(1). -/
def transpositionDeadline : Date := ⟨2001, 7, 3⟩

/-- Art. 22(2), second sentence: manufacturers may avail themselves of the Directive from this
    date. -/
def voluntaryFrom : Date := ⟨2001, 7, 3⟩

/-- Art. 22(2): application from 3 January 2002; Stage I of the Art. 12 table. -/
def applicationDate : Date := ⟨2002, 1, 3⟩

/-- Art. 21(1): repeal of Directives 79/113/EEC, 84/532/EEC to 84/538/EEC and 86/662/EEC. -/
def repealDate : Date := ⟨2002, 1, 3⟩

/-- Arts. 12 and 22(3): the reduced Stage II levels apply from 3 January 2006. -/
def stageIIDate : Date := ⟨2006, 1, 3⟩

/-- Art. 12, footnote (3): single-engine mobile cranes keep the Stage I figures until this date. -/
def singleEngineCraneStageIEnd : Date := ⟨2008, 1, 3⟩

/-- Art. 22: the dates are in order. -/
theorem dates_ordered :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < applicationDate ∧
      applicationDate < stageIIDate ∧ stageIIDate < singleEngineCraneStageIEnd := by
  decide

/-- Art. 22(2): the Directive is mandatory from 3 January 2002 and may be used from
    3 July 2001. -/
def mayUseDirective (d : Date) : Bool := decide (voluntaryFrom ≤ d)

/-- Art. 21(2): type-examination certificates and measurements under the repealed directives may
    be used in drawing up the technical documentation. -/
def oldCertificateUsable (issuedUnderRepealedDirective : Bool) : Bool := issuedUnderRepealedDirective

/-- Art. 20(1): the first Commission report is due by 3 January 2007. -/
def firstReport : Date := ⟨2007, 1, 3⟩

/-- Art. 20(1): report `n` (0 for the first) is due every four years after the first. -/
def reportDue (n : Nat) : Date := firstReport.addMonths (48 * n)

/-- Art. 18b(2): the delegation runs for five years from 26 July 2019. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 18b(2): end of the delegation period `n` (0 for the first; tacit extensions follow). -/
def delegationPeriodEnd (n : Nat) : Date := delegationStart.addMonths (60 * (n + 1))

/-- Art. 18b(2): the Commission report is due nine months before the end of the period `n`. -/
def delegationReportDeadline (n : Nat) : Date := delegationStart.addMonths (60 * n + 51)

/-- Art. 18b(2): Parliament or Council may oppose the extension not later than three months
    before the end of the period `n`. -/
def extensionOppositionDeadline (n : Nat) : Date := delegationStart.addMonths (60 * n + 57)

/-- Art. 18b(6): two months from notification for objections, extended by two months on the
    initiative of Parliament or Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 18b(6): the objection period ends no earlier than the notification. -/
theorem notified_le_objectionPeriodEnd {d : Date} (hd : d.Valid) (e : Bool) :
    d ≤ objectionPeriodEnd d e :=
  Date.toDays_le_addMonths hd _

/-! ## Annex I: the 57 types of equipment -/

/-- Annex I: the 57 types of equipment defined for the purposes of Arts. 12 and 13. -/
inductive AnnexI where
  | aerialAccessPlatform | brushCutter | buildersHoist | bandSaw | circularSawBench | chainSaw
  | combinedFlusherSuction | compactionMachine | compressor | concreteBreaker | mixer
  | constructionWinch | concreteSprayer | conveyorBelt | vehicleCooling | dozer | drillRig
  | dumper | siloLoading | excavator | excavatorLoader | glassRecyclingContainer | grader
  | grassTrimmer | hedgeTrimmer | highPressureFlusher | waterJetMachine | hydraulicHammer
  | hydraulicPowerPack | jointCutter | landfillCompactor | lawnmower | lawnTrimmer | leafBlower
  | leafCollector | liftTruck | loader | mobileCrane | mobileWasteContainer | motorHoe
  | paverFinisher | pilingEquipment | pipelayer | pisteCaterpillar | powerGenerator
  | powerSweeper | refuseVehicle | roadMilling | scarifier | shredder | snowRemover
  | suctionVehicle | towerCrane | trencher | truckMixer | waterPump | weldingGenerator
  deriving DecidableEq, Repr

/-- Annex I: all items in the order of the Annex. -/
def AnnexI.all : List AnnexI :=
  [.aerialAccessPlatform, .brushCutter, .buildersHoist, .bandSaw, .circularSawBench, .chainSaw,
   .combinedFlusherSuction, .compactionMachine, .compressor, .concreteBreaker, .mixer,
   .constructionWinch, .concreteSprayer, .conveyorBelt, .vehicleCooling, .dozer, .drillRig,
   .dumper, .siloLoading, .excavator, .excavatorLoader, .glassRecyclingContainer, .grader,
   .grassTrimmer, .hedgeTrimmer, .highPressureFlusher, .waterJetMachine, .hydraulicHammer,
   .hydraulicPowerPack, .jointCutter, .landfillCompactor, .lawnmower, .lawnTrimmer, .leafBlower,
   .leafCollector, .liftTruck, .loader, .mobileCrane, .mobileWasteContainer, .motorHoe,
   .paverFinisher, .pilingEquipment, .pipelayer, .pisteCaterpillar, .powerGenerator,
   .powerSweeper, .refuseVehicle, .roadMilling, .scarifier, .shredder, .snowRemover,
   .suctionVehicle, .towerCrane, .trencher, .truckMixer, .waterPump, .weldingGenerator]

/-- Annex I: the item number (1 to 57) of each type. -/
def AnnexI.number (i : AnnexI) : Nat := (AnnexI.all.idxOf i) + 1

/-- Annex I: there are 57 items. -/
theorem annexI_length : AnnexI.all.length = 57 := by decide

/-- Annex I: spot checks of the numbering against Arts. 12 and 13 (compaction machines item 8,
    lawnmowers 32, lift trucks 36, tower cranes 53, welding generators 57). -/
theorem annexI_numbers :
    AnnexI.compactionMachine.number = 8 ∧ AnnexI.lawnmower.number = 32 ∧
      AnnexI.liftTruck.number = 36 ∧ AnnexI.towerCrane.number = 53 ∧
      AnnexI.weldingGenerator.number = 57 := by decide

/-- Art. 12: the 22 indents of equipment subject to noise limits, in the order of the Article. -/
def art12Types : List AnnexI :=
  [.buildersHoist, .compactionMachine, .compressor, .concreteBreaker, .constructionWinch, .dozer,
   .dumper, .excavator, .excavatorLoader, .grader, .hydraulicPowerPack, .landfillCompactor,
   .lawnmower, .lawnTrimmer, .liftTruck, .loader, .mobileCrane, .motorHoe, .paverFinisher,
   .powerGenerator, .towerCrane, .weldingGenerator]

/-- Art. 13: the 41 indents of equipment subject to noise marking only. -/
def art13Types : List AnnexI :=
  [.aerialAccessPlatform, .brushCutter, .buildersHoist, .bandSaw, .circularSawBench, .chainSaw,
   .combinedFlusherSuction, .compactionMachine, .mixer, .constructionWinch, .concreteSprayer,
   .conveyorBelt, .vehicleCooling, .drillRig, .siloLoading, .glassRecyclingContainer,
   .grassTrimmer, .hedgeTrimmer, .highPressureFlusher, .waterJetMachine, .hydraulicHammer,
   .jointCutter, .leafBlower, .leafCollector, .liftTruck, .mobileWasteContainer, .paverFinisher,
   .pilingEquipment, .pipelayer, .pisteCaterpillar, .powerGenerator, .powerSweeper,
   .refuseVehicle, .roadMilling, .scarifier, .shredder, .snowRemover, .suctionVehicle,
   .trencher, .truckMixer, .waterPump]

/-- Arts. 12 and 13: 22 and 41 indents. -/
theorem lists_length : art12Types.length = 22 ∧ art13Types.length = 41 := by decide

/-- Arts. 12 and 13 with Annex I: every Annex I item is listed in one of the two Articles. -/
theorem every_item_listed :
    AnnexI.all.all (fun i => art12Types.contains i || art13Types.contains i) = true := by decide

/-- Arts. 12 and 13: the six items split between the two Articles (hoists, compaction machines,
    winches, lift trucks, paver-finishers, power generators). -/
theorem split_items :
    art12Types.filter (fun i => art13Types.contains i) =
      [.buildersHoist, .compactionMachine, .constructionWinch, .liftTruck, .paverFinisher,
       .powerGenerator] := by decide

/-! ## Scope and classification (Arts. 2, 12 and 13) -/

/-- Arts. 12 and 13: the drive of builders' hoists and construction winches. -/
inductive Drive where
  | combustion | electric
  deriving DecidableEq, Repr

/-- Annex I, item 8: the subdivisions of compaction machines. -/
inductive CompactionKind where
  | rideOnRoller | walkBehindRoller | towedRoller | vibratoryPlate | vibratoryRammer
  | explosionRammer
  deriving DecidableEq, Repr

/-- Annex I, item 36: rough-terrain trucks and other counterbalanced lift trucks. -/
inductive LiftTruckKind where
  | roughTerrain | other
  deriving DecidableEq, Repr

/-- Art. 12 table: wheeled or tracked machines, and steel tracks (footnote (2)). -/
inductive Running where
  | wheels | tracks | steelTracks
  deriving DecidableEq, Repr

/-- Arts. 2, 12 and 13: the facts about an item of equipment. Power in watts (thousandths of a
    kW), mass in grams, cutting width in millimetres. -/
structure Equipment where
  /-- Annex I: the type. -/
  item : AnnexI
  /-- Art. 12 table: net installed power P, in watts. -/
  powerW : Nat := 0
  /-- Art. 12 table, footnote (1): electric power Pel of generators, in watts. -/
  elPowerW : Nat := 0
  /-- Art. 12 table: mass m of hand-held concrete-breakers, in grams. -/
  massG : Nat := 0
  /-- Art. 12 table: cutting width L of lawnmowers and trimmers, in millimetres. -/
  cuttingWidthMm : Nat := 0
  /-- Arts. 12 and 13: drive of builders' hoists and construction winches. -/
  drive : Drive := .combustion
  /-- Annex I, item 8: kind of compaction machine. -/
  compaction : CompactionKind := .rideOnRoller
  /-- Art. 12 table: a roller is vibrating. -/
  vibrating : Bool := true
  /-- Art. 12 table: wheels or tracks of dozers, loaders and excavator-loaders. -/
  running : Running := .wheels
  /-- Annex I, item 36: kind of lift truck. -/
  liftTruckKind : LiftTruckKind := .roughTerrain
  /-- Annex I, item 36: specifically constructed for container handling (excluded). -/
  containerHandling : Bool := false
  /-- Arts. 12 and 13: rated capacity of a lift truck, in kg. -/
  ratedCapacityKg : Nat := 0
  /-- Arts. 12 and 13: paver-finisher with a high-compaction screed. -/
  highCompactionScreed : Bool := false
  /-- Art. 12, footnote (2): paver-finisher with a compacting screed. -/
  compactingScreed : Bool := false
  /-- Art. 12, footnote (3): single-engine mobile crane. -/
  singleEngine : Bool := false
  /-- Art. 12, footnote (2): internal combustion-engine concrete-breaker. -/
  combustionEngine : Bool := false
  /-- Art. 12: lawnmower that is agricultural or forestry equipment or a multi-purpose device. -/
  agriForestryOrMultiPurpose : Bool := false
  /-- Art. 12: installed power of the main motorised component of such a device, in watts. -/
  mainComponentPowerW : Nat := 0
  /-- Art. 13: an attachment (snow-removing machines are covered only when self-propelled). -/
  isAttachment : Bool := false
  /-- Art. 2(1): placed on the market as an entire unit suitable for the intended use. -/
  entireUnit : Bool := true
  /-- Art. 2(1): a non-powered attachment placed on the market separately. -/
  nonPoweredAttachment : Bool := false
  /-- Art. 2(2), first indent: primarily intended for transport by road, rail, air or waterway. -/
  primarilyTransport : Bool := false
  /-- Art. 2(2), second indent: specially designed for military, police or emergency services. -/
  militaryPoliceEmergency : Bool := false

/-- Arts. 12 and 13: subject to noise limits, to noise marking only, or not covered. -/
inductive Category where
  | noiseLimits | markingOnly | notCovered
  deriving DecidableEq, Repr

/-- Arts. 12 and 13: where the type is listed, with the splits and power ceilings of the lists. -/
def listed (e : Equipment) : Category :=
  match e.item with
  | .buildersHoist | .constructionWinch =>
      if e.drive == .combustion then .noiseLimits else .markingOnly
  | .compactionMachine => if e.compaction == .explosionRammer then .markingOnly else .noiseLimits
  | .compressor => if e.powerW < 350000 then .noiseLimits else .notCovered
  | .dozer | .dumper | .excavator | .excavatorLoader | .grader | .landfillCompactor | .loader =>
      if e.powerW < 500000 then .noiseLimits else .notCovered
  | .concreteBreaker | .hydraulicPowerPack | .lawnTrimmer | .mobileCrane | .towerCrane
  | .weldingGenerator => .noiseLimits
  | .lawnmower =>
      if e.agriForestryOrMultiPurpose && decide (20000 < e.mainComponentPowerW) then .notCovered
      else .noiseLimits
  | .liftTruck =>
      if e.containerHandling then .notCovered
      else if e.liftTruckKind == .other && decide (e.ratedCapacityKg ≤ 10000) then .markingOnly
      else .noiseLimits
  | .motorHoe => if e.powerW < 3000 then .noiseLimits else .notCovered
  | .paverFinisher => if e.highCompactionScreed then .markingOnly else .noiseLimits
  | .powerGenerator => if e.elPowerW < 400000 then .noiseLimits else .markingOnly
  | .snowRemover => if e.isAttachment then .notCovered else .markingOnly
  | _ => .markingOnly

/-- Art. 2(1): the attachments that remain covered (hand-held concrete-breakers and picks,
    hydraulic hammers). -/
def attachmentException (i : AnnexI) : Bool := i == .concreteBreaker || i == .hydraulicHammer

/-- Art. 2: the equipment is within the scope of the Directive. -/
def inScope (e : Equipment) : Bool :=
  (e.entireUnit || (e.nonPoweredAttachment && attachmentException e.item))
    && (!e.nonPoweredAttachment || attachmentException e.item)
    && !e.primarilyTransport && !e.militaryPoliceEmergency && listed e != .notCovered

/-- Arts. 2, 12 and 13: the category of the equipment. -/
def category (e : Equipment) : Category := if inScope e then listed e else .notCovered

/-- Art. 12: equipment subject to noise limits is of a type listed in Art. 12. -/
theorem noiseLimits_listed (e : Equipment) (h : listed e = .noiseLimits) :
    art12Types.contains e.item = true := by
  cases hi : e.item <;> simp only [listed, hi] at h <;>
    first | decide | (split at h <;> first | decide | cases h) | cases h |
      (split at h <;> first | decide | cases h | (split at h <;> first | decide | cases h))

/-- Art. 13: equipment subject to marking only is of a type listed in Art. 13. -/
theorem markingOnly_listed (e : Equipment) (h : listed e = .markingOnly) :
    art13Types.contains e.item = true := by
  cases hi : e.item <;> simp only [listed, hi] at h <;>
    first | decide | (split at h <;> first | decide | cases h) | cases h |
      (split at h <;> first | decide | cases h | (split at h <;> first | decide | cases h))

/-- Art. 2(2): military, police and emergency equipment is never covered. -/
theorem military_excluded (e : Equipment) (h : e.militaryPoliceEmergency = true) :
    category e = .notCovered := by
  simp [category, inScope, h]

/-- Arts. 12 and 13: builders' hoists depend only on the drive. -/
theorem hoist_split (e : Equipment) (hi : e.item = .buildersHoist) :
    listed e = if e.drive == .combustion then .noiseLimits else .markingOnly := by
  simp [listed, hi]

/-! ## Exact rounding of the logarithmic formulas (Art. 12) -/

/-- Helper for Art. 12 (rounding rule): `L` is at most `c + k lg (x / 1000)` rounded to the
    nearest integer (0.5 rounded up), i.e. `L - 1/2 <= c + k lg P`, squared out of the
    logarithm: `10^(2L) * 1000^(2k) <= 10^(2c+1) * x^(2k)`. -/
def fits (c k x L : Nat) : Bool :=
  decide (10 ^ (2 * L) * 1000 ^ (2 * k) ≤ 10 ^ (2 * c + 1) * x ^ (2 * k))

/-- Helper for Art. 12: `fits` is downward closed in the level. -/
theorem fits_antitone {c k x L L' : Nat} (h : L' ≤ L) (hf : fits c k x L = true) :
    fits c k x L' = true := by
  simp only [fits, decide_eq_true_eq] at *
  have : 10 ^ (2 * L') ≤ 10 ^ (2 * L) := Nat.pow_le_pow_right (by decide) (by omega)
  exact Nat.le_trans (Nat.mul_le_mul this (Nat.le_refl _)) hf

/-- Helper for Art. 12: `fits` is monotone in the quantity. -/
theorem fits_mono_x {c k x y L : Nat} (h : x ≤ y) (hf : fits c k x L = true) :
    fits c k y L = true := by
  simp only [fits, decide_eq_true_eq] at *
  have : x ^ (2 * k) ≤ y ^ (2 * k) := Nat.pow_le_pow_left h _
  exact Nat.le_trans hf (Nat.mul_le_mul (Nat.le_refl _) this)

/-- Helper for Art. 12: `fits` is monotone in the constant of the formula. -/
theorem fits_mono_c {c c' k x L : Nat} (h : c ≤ c') (hf : fits c k x L = true) :
    fits c' k x L = true := by
  simp only [fits, decide_eq_true_eq] at *
  have : 10 ^ (2 * c + 1) ≤ 10 ^ (2 * c' + 1) := Nat.pow_le_pow_right (by decide) (by omega)
  exact Nat.le_trans hf (Nat.mul_le_mul this (Nat.le_refl _))

/-- Helper for Art. 12: the largest level up to `n` that fits (0 if none). -/
def searchLevel (c k x : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => if fits c k x (n + 1) then n + 1 else searchLevel c k x n

/-- Helper for Art. 12: the search stays below its bound. -/
theorem searchLevel_le (c k x n : Nat) : searchLevel c k x n ≤ n := by
  induction n with
  | zero => simp [searchLevel]
  | succ n ih => simp only [searchLevel]; split <;> omega

/-- Helper for Art. 12: the search result fits, unless it is 0. -/
theorem searchLevel_fits (c k x n : Nat) :
    searchLevel c k x n = 0 ∨ fits c k x (searchLevel c k x n) = true := by
  induction n with
  | zero => simp [searchLevel]
  | succ n ih =>
    simp only [searchLevel]
    split
    · next h => exact Or.inr h
    · exact ih

/-- Helper for Art. 12: no level above the search result (up to the bound) fits. -/
theorem searchLevel_max (c k x n L : Nat) (h1 : searchLevel c k x n < L) (h2 : L ≤ n) :
    fits c k x L = false := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [searchLevel] at h1
    split at h1
    · omega
    · next hf =>
      by_cases hL : L = n + 1
      · subst hL; simpa using hf
      · exact ih h1 (by omega)

/-- Helper for Art. 12: the cap of the search, far above every level of the table. -/
def levelBound : Nat := 127

/-- Art. 12: `c + k lg (x / 1000)` rounded to the nearest integer (from 0.5 upwards). -/
def logLevel (c k x : Nat) : Nat := searchLevel c k x levelBound

/-- Art. 12: a positive level `L` is at most the rounded value exactly when it fits. -/
theorem le_logLevel_iff {c k x L : Nat} (h1 : 1 ≤ L) (h2 : L ≤ levelBound) :
    L ≤ logLevel c k x ↔ fits c k x L = true := by
  constructor
  · intro h
    rcases searchLevel_fits c k x levelBound with h0 | hf
    · simp only [logLevel] at h; omega
    · exact fits_antitone h hf
  · intro hf
    apply Nat.le_of_not_lt
    intro hlt
    have := searchLevel_max c k x levelBound L hlt h2
    rw [this] at hf
    cases hf

/-- Art. 12, rounding rule: the computed level `L` satisfies `L - 1/2 <= c + k lg P` and
    `c + k lg P < L + 1/2` (stated through `fits`). -/
theorem logLevel_rounding {c k x : Nat} (h1 : 1 ≤ logLevel c k x)
    (h2 : logLevel c k x < levelBound) :
    fits c k x (logLevel c k x) = true ∧ fits c k x (logLevel c k x + 1) = false :=
  ⟨(le_logLevel_iff h1 (by omega)).1 (Nat.le_refl _),
   searchLevel_max c k x levelBound (logLevel c k x + 1) (Nat.lt_succ_self _) (by omega)⟩

/-- Art. 12: the rounded level grows with the power or mass. -/
theorem logLevel_mono_x {c k x y : Nat} (h : x ≤ y) : logLevel c k x ≤ logLevel c k y := by
  rcases Nat.eq_zero_or_pos (logLevel c k x) with h0 | hpos
  · omega
  · have hb : logLevel c k x ≤ levelBound := searchLevel_le c k x levelBound
    have hf := (le_logLevel_iff (c := c) (k := k) (x := x) hpos hb).1 (Nat.le_refl _)
    exact (le_logLevel_iff hpos hb).2 (fits_mono_x h hf)

/-- Art. 12: the rounded level grows with the constant of the formula. -/
theorem logLevel_mono_c {c c' k x : Nat} (h : c ≤ c') : logLevel c k x ≤ logLevel c' k x := by
  rcases Nat.eq_zero_or_pos (logLevel c k x) with h0 | hpos
  · omega
  · have hb : logLevel c k x ≤ levelBound := searchLevel_le c k x levelBound
    have hf := (le_logLevel_iff (c := c) (k := k) (x := x) hpos hb).1 (Nat.le_refl _)
    exact (le_logLevel_iff hpos hb).2 (fits_mono_c h hf)

/-! ## The Art. 12 table -/

/-- Art. 12 table: the quantity in a logarithmic formula. -/
inductive Quantity where
  /-- Net installed power P in kW. -/
  | power
  /-- Electric power Pel in kW (footnote (1)). -/
  | elPower
  /-- Mass m in kg. -/
  | mass
  deriving DecidableEq, Repr

/-- Art. 12 table: the value of the quantity, in thousandths of its unit. -/
def Quantity.value (e : Equipment) : Quantity → Nat
  | .power => e.powerW
  | .elPower => e.elPowerW
  | .mass => e.massG

/-- Art. 12 table: a cell is a fixed level or `c + k lg Q`. -/
inductive Formula where
  | const (dB : Nat)
  | log (c k : Nat) (q : Quantity)
  deriving DecidableEq, Repr

/-- Art. 12 table and rounding rule: the permissible level of a cell for the equipment. -/
def Formula.eval (e : Equipment) : Formula → Nat
  | .const n => n
  | .log c k q => logLevel c k (q.value e)

/-- Helper for Art. 12: lower the constant of a cell by `d` dB. -/
def Formula.lower (d : Nat) : Formula → Formula
  | .const n => .const (n - d)
  | .log c k q => .log (c - d) k q

/-- Art. 12 table: the nine rows. -/
inductive Row where
  /-- Compaction machines (vibrating rollers, vibratory plates, vibratory rammers). -/
  | vibratoryCompaction
  /-- Tracked dozers, tracked loaders, tracked excavator-loaders. -/
  | tracked
  /-- Wheeled dozers, loaders and excavator-loaders, dumpers, graders, loader-type landfill
      compactors, lift trucks, mobile cranes, non-vibrating rollers, paver-finishers, hydraulic
      power packs. -/
  | wheeled
  /-- Excavators, builders' hoists, construction winches, motor hoes. -/
  | excavators
  /-- Hand-held concrete-breakers and picks. -/
  | concreteBreakers
  /-- Tower cranes. -/
  | towerCranes
  /-- Welding and power generators. -/
  | generators
  /-- Compressors. -/
  | compressors
  /-- Lawnmowers, lawn trimmers and lawn-edge trimmers. -/
  | lawnmowers
  deriving DecidableEq, Repr

/-- Art. 12 table: the band of the second column (power, mass or width), from the lowest. -/
inductive Band where
  | b0 | b1 | b2 | b3
  deriving DecidableEq, Repr

/-- Art. 12 table: Stage I (from 3 January 2002) and Stage II (from 3 January 2006). -/
inductive Stage where
  | I | II
  deriving DecidableEq, Repr

/-- Art. 12: the table of permissible sound power levels in dB/1 pW, cell by cell. -/
def table : Row → Band → Stage → Formula
  | .vibratoryCompaction, .b0, .I => .const 108
  | .vibratoryCompaction, .b0, .II => .const 105
  | .vibratoryCompaction, .b1, .I => .const 109
  | .vibratoryCompaction, .b1, .II => .const 106
  | .vibratoryCompaction, _, .I => .log 89 11 .power
  | .vibratoryCompaction, _, .II => .log 86 11 .power
  | .tracked, .b0, .I => .const 106
  | .tracked, .b0, .II => .const 103
  | .tracked, _, .I => .log 87 11 .power
  | .tracked, _, .II => .log 84 11 .power
  | .wheeled, .b0, .I => .const 104
  | .wheeled, .b0, .II => .const 101
  | .wheeled, _, .I => .log 85 11 .power
  | .wheeled, _, .II => .log 82 11 .power
  | .excavators, .b0, .I => .const 96
  | .excavators, .b0, .II => .const 93
  | .excavators, _, .I => .log 83 11 .power
  | .excavators, _, .II => .log 80 11 .power
  | .concreteBreakers, .b0, .I => .const 107
  | .concreteBreakers, .b0, .II => .const 105
  | .concreteBreakers, .b1, .I => .log 94 11 .mass
  | .concreteBreakers, .b1, .II => .log 92 11 .mass
  | .concreteBreakers, _, .I => .log 96 11 .mass
  | .concreteBreakers, _, .II => .log 94 11 .mass
  | .towerCranes, _, .I => .log 98 1 .power
  | .towerCranes, _, .II => .log 96 1 .power
  | .generators, .b1, .I => .log 98 1 .elPower
  | .generators, .b1, .II => .log 96 1 .elPower
  | .generators, _, .I => .log 97 1 .elPower
  | .generators, _, .II => .log 95 1 .elPower
  | .compressors, .b0, .I => .const 99
  | .compressors, .b0, .II => .const 97
  | .compressors, _, .I => .log 97 2 .power
  | .compressors, _, .II => .log 95 2 .power
  | .lawnmowers, .b0, .I => .const 96
  | .lawnmowers, .b0, .II => .const 94
  | .lawnmowers, .b3, .I => .const 105
  | .lawnmowers, .b3, .II => .const 103
  | .lawnmowers, _, .I => .const 100
  | .lawnmowers, _, .II => .const 98

/-- Art. 12 table: the Stage II reduction of each row (3 dB or 2 dB). -/
def Row.reduction : Row → Nat
  | .vibratoryCompaction | .tracked | .wheeled | .excavators => 3
  | _ => 2

/-- Art. 12 table: every Stage II cell is the Stage I cell lowered by the row's reduction. -/
theorem table_stageII_reduction (r : Row) (b : Band) :
    table r b .II = (table r b .I).lower r.reduction := by
  cases r <;> cases b <;> rfl

/-- Art. 12 table: no Stage II cell exceeds the Stage I cell. -/
theorem table_II_le_I (r : Row) (b : Band) (e : Equipment) :
    (table r b .II).eval e ≤ (table r b .I).eval e := by
  cases r <;> cases b <;> simp only [table, Formula.eval] <;>
    first | omega | exact logLevel_mono_c (by omega)

/-- Art. 12 table: the band of the equipment in its row (P <= 8, 8 < P <= 70, P > 70 kW, and so
    on). -/
def band (r : Row) (e : Equipment) : Band :=
  match r with
  | .vibratoryCompaction =>
      if e.powerW ≤ 8000 then .b0 else if e.powerW ≤ 70000 then .b1 else .b2
  | .tracked | .wheeled => if e.powerW ≤ 55000 then .b0 else .b1
  | .excavators | .compressors => if e.powerW ≤ 15000 then .b0 else .b1
  | .concreteBreakers =>
      if e.massG ≤ 15000 then .b0 else if e.massG < 30000 then .b1 else .b2
  | .towerCranes => .b0
  | .generators => if e.elPowerW ≤ 2000 then .b0 else if e.elPowerW ≤ 10000 then .b1 else .b2
  | .lawnmowers =>
      if e.cuttingWidthMm ≤ 500 then .b0 else if e.cuttingWidthMm ≤ 700 then .b1
      else if e.cuttingWidthMm ≤ 1200 then .b2 else .b3

/-- Art. 12 table: vibratory compaction machines (vibrating rollers, plates, rammers). -/
def CompactionKind.vibratory (k : CompactionKind) (vibrating : Bool) : Bool :=
  match k with
  | .vibratoryPlate | .vibratoryRammer => true
  | .explosionRammer => false
  | _ => vibrating

/-- Art. 12 table: the row of equipment subject to noise limits. -/
def row? (e : Equipment) : Option Row :=
  if category e == .noiseLimits then
    match e.item with
    | .compactionMachine =>
        if e.compaction.vibratory e.vibrating then some .vibratoryCompaction else some .wheeled
    | .dozer | .loader | .excavatorLoader =>
        if e.running == .wheels then some .wheeled else some .tracked
    | .dumper | .grader | .landfillCompactor | .liftTruck | .mobileCrane | .paverFinisher
    | .hydraulicPowerPack => some .wheeled
    | .excavator | .buildersHoist | .constructionWinch | .motorHoe => some .excavators
    | .concreteBreaker => some .concreteBreakers
    | .towerCrane => some .towerCranes
    | .weldingGenerator | .powerGenerator => some .generators
    | .compressor => some .compressors
    | .lawnmower | .lawnTrimmer => some .lawnmowers
    | _ => none
  else none

/-- Art. 12, footnote (2): the Stage II figure of the equipment's cell is merely indicative (the
    cell carries the footnote and the equipment is in the footnote list). -/
def stageIIIndicative (e : Equipment) : Bool :=
  match row? e with
  | some .vibratoryCompaction =>
      (e.compaction == .walkBehindRoller && e.vibrating)
        || (e.compaction == .vibratoryPlate && decide (3000 < e.powerW))
        || e.compaction == .vibratoryRammer
  | some .tracked =>
      (e.item == .dozer && e.running == .steelTracks)
        || (e.item == .loader && e.running == .steelTracks && decide (55000 < e.powerW))
  | some .wheeled => e.item == .liftTruck || (e.item == .paverFinisher && e.compactingScreed)
  | some .concreteBreakers =>
      e.combustionEngine && decide (15000 < e.massG) && decide (e.massG < 30000)
  | some .lawnmowers => decide (e.cuttingWidthMm ≤ 500) || decide (700 < e.cuttingWidthMm)
  | _ => false

/-- Arts. 12 and 22(3) with footnotes (2) and (3): the stage whose figures apply on the date of
    placing on the market. -/
def applicableStage (e : Equipment) (placed : Date) : Stage :=
  if placed < stageIIDate then .I
  else if stageIIIndicative e then .I
  else if e.item == .mobileCrane && e.singleEngine && decide (placed ≤ singleEngineCraneStageIEnd)
  then .I
  else .II

/-- Art. 12: the permissible sound power level of the equipment on the date of placing, if it is
    subject to noise limits. -/
def permissibleLevel (e : Equipment) (placed : Date) : Option Nat :=
  (row? e).map fun r => (table r (band r e) (applicableStage e placed)).eval e

/-- Arts. 12 and 22(3): once Stage II applies to the equipment, it keeps applying. -/
theorem applicableStage_mono (e : Equipment) {d1 d2 : Date} (h : d1 ≤ d2)
    (h1 : applicableStage e d1 = .II) : applicableStage e d2 = .II := by
  simp only [applicableStage] at h1 ⊢
  split at h1
  · cases h1
  · rename_i a1
    split at h1
    · cases h1
    · rename_i ind
      split at h1
      · cases h1
      · rename_i cr
        have h' : d1.toDays ≤ d2.toDays := h
        have a2 : ¬ d2 < stageIIDate := by
          intro h2
          apply a1
          show d1.toDays < stageIIDate.toDays
          have : d2.toDays < stageIIDate.toDays := h2
          omega
        simp only [a2, ind, Bool.false_eq_true, ↓reduceIte]
        rw [ite_eq_right_iff]
        intro hc
        exfalso
        apply cr
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hc ⊢
        refine ⟨hc.1, ?_⟩
        show d1.toDays ≤ singleEngineCraneStageIEnd.toDays
        have : d2.toDays ≤ singleEngineCraneStageIEnd.toDays := hc.2
        omega

/-- Arts. 12 and 22(3): the permissible level never rises with a later date of placing. -/
theorem permissibleLevel_antitone (e : Equipment) {d1 d2 : Date} (h : d1 ≤ d2) {p1 p2 : Nat}
    (h1 : permissibleLevel e d1 = some p1) (h2 : permissibleLevel e d2 = some p2) : p2 ≤ p1 := by
  simp only [permissibleLevel] at h1 h2
  cases hr : row? e with
  | none => simp [hr] at h1
  | some r =>
    simp only [hr, Option.map_some, Option.some.injEq] at h1 h2
    subst h1 h2
    cases hs1 : applicableStage e d1
    · cases hs2 : applicableStage e d2
      · exact Nat.le_refl _
      · exact table_II_le_I r _ e
    · rw [applicableStage_mono e h hs1]
      exact Nat.le_refl _

/-- Art. 12: the guaranteed level does not exceed the permissible level (always true for
    equipment without limits). -/
def meetsLimit (e : Equipment) (placed : Date) (guaranteed : Nat) : Bool :=
  match permissibleLevel e placed with
  | none => true
  | some p => decide (guaranteed ≤ p)

/-- Art. 12: a permissible level exists exactly for equipment subject to noise limits. -/
theorem permissibleLevel_isSome (e : Equipment) (d : Date) (h : permissibleLevel e d ≠ none) :
    category e = .noiseLimits := by
  simp only [permissibleLevel, row?] at h
  by_cases hc : category e = .noiseLimits
  · exact hc
  · simp [hc] at h

/-! ## Measured and guaranteed levels, Annex III -/

/-- Art. 3(e) and (f): the guaranteed level includes the uncertainties, so it is not below the
    measured level. -/
def guaranteedConsistent (measured guaranteed : Nat) : Bool := decide (measured ≤ guaranteed)

/-- Annex III (as amended by Delegated Regulation 2024/1208): the measurement method. -/
inductive Method where
  /-- The current Annex III. -/
  | current
  /-- The version of Annex III applicable before 22 May 2025. -/
  | beforeMay2025
  deriving DecidableEq, Repr

/-- Annex III, introduction: for Art. 12 equipment, the pre-22 May 2025 method is used when the
    two methods give different conformity results. -/
def methodToUse (e : Equipment) (conformsCurrent conformsPrevious : Bool) : Method :=
  if category e == .noiseLimits && conformsCurrent != conformsPrevious then .beforeMay2025
  else .current

/-- Annex III: the conformity outcome under the method to be used. -/
def conformityOutcome (e : Equipment) (conformsCurrent conformsPrevious : Bool) : Bool :=
  match methodToUse e conformsCurrent conformsPrevious with
  | .current => conformsCurrent
  | .beforeMay2025 => conformsPrevious

/-- Annex III: for Art. 12 equipment, the pre-22 May 2025 method always decides conformity. -/
theorem previous_method_decides (e : Equipment) (h : category e = .noiseLimits)
    (cc cp : Bool) : conformityOutcome e cc cp = cp := by
  cases cc <;> cases cp <;> simp [conformityOutcome, methodToUse, h]

/-- Art. 18a: delegated acts amending Annex III must not directly affect the measured level of
    Art. 12 equipment. -/
def delegatedActWithinPower (directImpactOnArt12Levels : Bool) : Bool := !directImpactOnArt12Levels

/-! ## Marking (Art. 11, Annex IV) -/

/-- Art. 11 and Annex IV: the CE marking and the indication of the guaranteed level. -/
structure NoiseMarking where
  /-- Art. 11(1) and Annex IV: the CE marking, under the general rules of Regulation (EC)
      No 765/2008 (Art. 30 and Annex II; 5 mm minimum, as in Annex IV). -/
  ce : Accreditation.CEAffixing := {}
  /-- Annex IV: the single-number guaranteed sound power level shown, in dB. -/
  shownLevel : Option Nat := none
  /-- Annex IV: the sign LWA. -/
  lwaSign : Bool := true
  /-- Annex IV: the pictogram. -/
  pictogram : Bool := true
  /-- Art. 11(3): visible, legible and indelible on each item. -/
  visibleLegibleIndelible : Bool := true
  /-- Art. 11(4): markings likely to mislead as to the guaranteed level. -/
  misleading : Bool := false
  /-- Art. 11(4): other markings reduce the visibility or legibility. -/
  reducesVisibility : Bool := false
  /-- Annex IV: vertical dimension of the indication, in mm. -/
  indicationHeightMm : Nat := 40

/-- Art. 11(1) to (4) and Annex IV: the marking is lawful for the guaranteed level. -/
def NoiseMarking.valid (m : NoiseMarking) (guaranteed : Nat) : Bool :=
  m.ce.lawful && m.shownLevel == some guaranteed && m.lwaSign && m.pictogram
    && m.visibleLegibleIndelible && !m.misleading && !m.reducesVisibility

/-- Annex IV: the indication "should, if possible" be at least 40 mm high. -/
def NoiseMarking.recommendedSize (m : NoiseMarking) : Bool := decide (40 ≤ m.indicationHeightMm)

/-- Annex IV: the 40 mm size is a recommendation; a smaller indication can still be valid. -/
theorem small_indication_valid :
    (({ shownLevel := some 101, indicationHeightMm := 20 } : NoiseMarking).valid 101) = true ∧
      ({ shownLevel := some 101, indicationHeightMm := 20 } : NoiseMarking).recommendedSize
        = false := by
  decide

/-- Art. 11(2) and Annex IV: a valid marking shows exactly the guaranteed level. -/
theorem valid_shows_guaranteed (m : NoiseMarking) (g : Nat) (h : m.valid g = true) :
    m.shownLevel = some g := by
  simp only [NoiseMarking.valid, Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.1.1.2

/-! ## Declaration of conformity (Art. 8, Annex II) -/

/-- Annex II: the particulars of the EC declaration of conformity. -/
inductive DeclarationItem where
  | manufacturer | documentationKeeper | description | procedureAndNotifiedBody
  | measuredLevel | guaranteedLevel | directiveReference | conformityStatement
  | otherDirectives | placeAndDate | signatory
  deriving DecidableEq, Repr

/-- Annex II: the required particulars; the other directives only "where appropriate". -/
def requiredItems (otherDirectivesApplied : Bool) : List DeclarationItem :=
  [.manufacturer, .documentationKeeper, .description, .procedureAndNotifiedBody, .measuredLevel,
   .guaranteedLevel, .directiveReference, .conformityStatement, .placeAndDate, .signatory]
    ++ (if otherDirectivesApplied then [.otherDirectives] else [])

/-- Art. 8(1) and Annex II: the declaration contains the minimum content. -/
def declarationComplete (otherDirectivesApplied : Bool) (items : List DeclarationItem) : Bool :=
  (requiredItems otherDirectivesApplied).all items.contains

/-- Art. 8(3) and Annexes V(2), VI(2), VIII(5): documents kept for ten years after the last
    manufacture. -/
def retentionEnd (lastManufactured : Date) : Date := lastManufactured.addMonths 120

/-- Annex VII(5): copies of the certificate kept for ten years from placing on the market. -/
def certificateRetentionEnd (placed : Date) : Date := placed.addMonths 120

/-! ## Conformity assessment (Art. 14, Annexes V to VIII) -/

/-- Art. 14: the conformity assessment procedures. -/
inductive Procedure where
  /-- Annex V: internal control of production. -/
  | internalControl
  /-- Annex VI: internal control with assessment of technical documentation and periodical
      checking. -/
  | internalControlPeriodicChecking
  /-- Annex VII: unit verification. -/
  | unitVerification
  /-- Annex VIII: full quality assurance. -/
  | fullQualityAssurance
  deriving DecidableEq, Repr

/-- Art. 14: the Annex of each procedure. -/
def Procedure.annex : Procedure → Nat
  | .internalControl => 5
  | .internalControlPeriodicChecking => 6
  | .unitVerification => 7
  | .fullQualityAssurance => 8

/-- Annexes V to VIII: the procedures of Annexes VI to VIII involve a notified body. -/
def Procedure.needsNotifiedBody : Procedure → Bool
  | .internalControl => false
  | _ => true

/-- Art. 14(1) and (2): the procedures open to each category. -/
def procedureAllowed : Category → Procedure → Bool
  | .noiseLimits, p => p != .internalControl
  | .markingOnly, p => p == .internalControl
  | .notCovered, _ => false

/-- Art. 14(1): equipment subject to noise limits always involves a notified body. -/
theorem limits_need_notified_body (p : Procedure) (h : procedureAllowed .noiseLimits p = true) :
    p.needsNotifiedBody = true := by
  cases p <;> simp_all [procedureAllowed, Procedure.needsNotifiedBody]

/-- Art. 14(2): equipment subject to marking only involves no notified body. -/
theorem marking_no_notified_body (p : Procedure) (h : procedureAllowed .markingOnly p = true) :
    p.needsNotifiedBody = false := by
  cases p <;> simp_all [procedureAllowed, Procedure.needsNotifiedBody]

/-- Art. 14(3): the Commission and any other Member State obtain the conformity assessment
    information on a reasoned request. -/
def informationObtainable (reasonedRequest : Bool) : Bool := reasonedRequest

/-- Annex VI(5): the CE marking may be affixed only after the notified body's report confirms
    the technical documentation. -/
def annexVIMayAffixCE (reportConfirmsDocumentation : Bool) : Bool := reportConfirmsDocumentation

/-- Annex VI(6): the two production-phase variants. -/
inductive ProductionCheck where
  /-- Periodical checks of marking, declaration and uncertainty evaluation. -/
  | periodicalChecks
  /-- Product checks at random intervals with noise tests on a sample. -/
  | randomProductChecks
  deriving DecidableEq, Repr

/-- Annex VI(6): noise tests are needed in the first variant only if the checks are
    unsatisfactory, and always in the second. -/
def noiseTestsRequired (v : ProductionCheck) (checksUnsatisfactory : Bool) : Bool :=
  match v with
  | .periodicalChecks => checksUnsatisfactory
  | .randomProductChecks => true

/-- Annex VI(6): a check at least once every three years. -/
def nextCheckLatest (lastCheck : Date) : Date := lastCheck.addMonths 36

/-- Annex VI(6): the next check is in time. -/
def checkInTime (lastCheck nextCheck : Date) : Bool := decide (nextCheck ≤ nextCheckLatest lastCheck)

/-- Annex VII(4): the certificate is issued when the equipment meets the Directive; a refusal
    states detailed grounds. -/
def unitCertificateIssued (meetsDirective : Bool) : Bool := meetsDirective

/-- Annex VIII(3.3): the assessment of a quality assurance system. -/
structure QAAssessment where
  /-- Annex VIII(3.2): the system ensures compliance. -/
  meetsPoint32 : Bool
  /-- Annex VIII(3.3): the system implements EN ISO 9001 (presumption of conformity). -/
  implementsENISO9001 : Bool := false
  /-- Annex VIII(3.3): an auditor with experience in the equipment technology. -/
  experiencedAuditor : Bool := true
  /-- Annex VIII(3.3): an assessment visit to the manufacturer's premises. -/
  siteVisit : Bool := true

/-- Annex VIII(3.3): the system is approved after a proper assessment. -/
def QAAssessment.approved (q : QAAssessment) : Bool :=
  q.experiencedAuditor && q.siteVisit && (q.meetsPoint32 || q.implementsENISO9001)

/-- Annex VIII(3.3): without an assessment visit no approval is possible. -/
theorem qa_needs_visit (q : QAAssessment) (h : q.siteVisit = false) : q.approved = false := by
  simp [QAAssessment.approved, h]

/-! ## Placing on the market (Arts. 4 to 7) -/

/-- Art. 4(2): who bears the obligations. -/
inductive Responsible where
  | manufacturer | authorisedRepresentative | personPlacing
  deriving DecidableEq, Repr

/-- Art. 4(1) and (2): the manufacturer or its representative established in the Union, or else
    the person placing the equipment on the market. -/
def responsible (manufacturerInUnion representativeInUnion : Bool) : Responsible :=
  if manufacturerInUnion then .manufacturer
  else if representativeInUnion then .authorisedRepresentative
  else .personPlacing

/-- Art. 4: the facts of a placing on the market or putting into service. -/
structure Placing where
  /-- The equipment. -/
  equipment : Equipment
  /-- The date of placing on the market (from 3 January 2002). -/
  date : Date
  /-- Art. 3(e): the measured sound power level, in dB. -/
  measured : Nat
  /-- Art. 3(f): the guaranteed sound power level, in dB. -/
  guaranteed : Nat
  /-- Art. 14: the procedure followed. -/
  procedure : Procedure
  /-- Art. 4(1), second indent: the procedure has been completed. -/
  procedureCompleted : Bool := true
  /-- Art. 11: the marking. -/
  marking : NoiseMarking
  /-- Art. 8 and Annex II: the particulars in the declaration. -/
  declaration : List DeclarationItem
  /-- Annex II: other directives applied. -/
  otherDirectivesApplied : Bool := false

/-- Art. 4(1): the conditions for placing covered equipment on the market. -/
def Placing.compliant (x : Placing) : Bool :=
  procedureAllowed (category x.equipment) x.procedure && x.procedureCompleted
    && meetsLimit x.equipment x.date x.guaranteed
    && guaranteedConsistent x.measured x.guaranteed
    && x.marking.valid x.guaranteed
    && declarationComplete x.otherDirectivesApplied x.declaration

/-- Arts. 4(1) and 5(1): the equipment may be placed on the market (equipment outside the
    Directive is not restricted by it). -/
def Placing.mayPlace (x : Placing) : Bool :=
  category x.equipment == .notCovered || x.compliant

/-- Arts. 4(1), 9(2)(a) and 12: equipment whose guaranteed level exceeds the permissible level
    may not be placed on the market. -/
theorem exceeding_blocked (x : Placing) {p : Nat}
    (hp : permissibleLevel x.equipment x.date = some p) (hg : p < x.guaranteed) :
    x.mayPlace = false := by
  have hc := permissibleLevel_isSome x.equipment x.date (by simp [hp])
  simp only [Placing.mayPlace, Placing.compliant, meetsLimit, hp, hc]
  have : decide (x.guaranteed ≤ p) = false := by simp; omega
  simp [this]

/-- Arts. 4(1) and 11: covered equipment needs a lawful CE marking. -/
theorem needs_ce (x : Placing) (hc : category x.equipment ≠ .notCovered)
    (h : x.marking.ce.lawful = false) : x.mayPlace = false := by
  simp [Placing.mayPlace, Placing.compliant, NoiseMarking.valid, h, hc]

/-- Art. 7: equipment with the CE marking, the guaranteed level and the declaration is presumed
    to conform. -/
def presumedConforming (ceMarking guaranteedIndication declaration : Bool) : Bool :=
  ceMarking && guaranteedIndication && declaration

/-- Art. 6(1): Member States may not impede compliant equipment bearing the markings. -/
def mayImpede (complies marked declared : Bool) : Bool := !(complies && marked && declared)

/-- Art. 6(2): non-conforming equipment may be shown at trade fairs with a visible sign. -/
def mayShowAtEvent (conforms visibleSign : Bool) : Bool := conforms || visibleSign

/-! ## Market surveillance (Arts. 9 and 10) -/

/-- Art. 9: the measures of the Member State. -/
inductive Measure where
  | none
  /-- Art. 9(1): require the manufacturer to bring the equipment into conformity. -/
  | bringIntoConformity
  /-- Art. 9(2): restrict or prohibit placing, or withdraw. -/
  | restrictOrWithdraw
  deriving DecidableEq, Repr

/-- Art. 9(1) and (2): limits exceeded lead at once to restriction; other non-compliance first
    to corrective measures, then to restriction if it continues. -/
def art9Measure (exceedsLimit nonCompliant persistsDespiteMeasures : Bool) : Measure :=
  if exceedsLimit then .restrictOrWithdraw
  else if !nonCompliant then .none
  else if persistsDespiteMeasures then .restrictOrWithdraw
  else .bringIntoConformity

/-- Art. 9(2): restrictive measures are notified at once to the Commission and the other Member
    States. -/
def mustInformCommission (m : Measure) : Bool := m == .restrictOrWithdraw

/-- Art. 9(2)(a): exceeding the limits needs no prior corrective step. -/
theorem exceed_restricts (n p : Bool) : art9Measure true n p = .restrictOrWithdraw := rfl

/-- Art. 9(2)(b): a first finding of other non-compliance does not justify restriction. -/
theorem first_finding_corrective : art9Measure false true false = .bringIntoConformity := rfl

/-- Art. 10: a restrictive measure states its exact reasons and the remedies and time limits. -/
def art10Compliant (statesReasons notifiedWithRemedies : Bool) : Bool :=
  statesReasons && notifiedWithRemedies

/-! ## Notified bodies (Art. 15, Annex IX) -/

/-- Annex IX: the minimum criteria for bodies. -/
structure BodyCriteria where
  /-- Annex IX(1): independence from designers, builders, suppliers and installers. -/
  independent : Bool := true
  /-- Annex IX(2): integrity and freedom from pressures. -/
  integrity : Bool := true
  /-- Annex IX(3): staff and facilities. -/
  resources : Bool := true
  /-- Annex IX(4): staff training and knowledge. -/
  competentStaff : Bool := true
  /-- Annex IX(5): remuneration independent of the number or results of tests. -/
  remunerationIndependent : Bool := true
  /-- Annex IX(6): liability insurance. -/
  insured : Bool := true
  /-- Annex IX(6): liability assumed by the State or Member State directly responsible. -/
  stateLiability : Bool := false
  /-- Annex IX(7): professional secrecy. -/
  secrecy : Bool := true

/-- Annex IX: the criteria are met. -/
def BodyCriteria.met (b : BodyCriteria) : Bool :=
  b.independent && b.integrity && b.resources && b.competentStaff && b.remunerationIndependent
    && (b.insured || b.stateLiability) && b.secrecy

/-- Art. 15(2): a Member State may appoint only bodies meeting Annex IX, and is not obliged to. -/
def mayAppoint (b : BodyCriteria) : Bool := b.met

/-- Art. 15(5): the notification is withdrawn when the body no longer meets Annex IX. -/
def mustWithdraw (notified : Bool) (b : BodyCriteria) : Bool := notified && !b.met

/-- Annex IX(6): State liability replaces insurance. -/
theorem state_liability_suffices : mayAppoint { insured := false, stateLiability := true } = true :=
  rfl

/-! ## National use rules (Art. 17) -/

/-- Art. 17: national rules Member States may still adopt. -/
inductive UseRule where
  /-- Use in sensitive areas, including restricted working hours. -/
  | sensitiveAreas
  /-- Protection of persons using the equipment. -/
  | userProtection (requiresUnspecifiedModification : Bool)
  deriving DecidableEq, Repr

/-- Art. 17: the rule is compatible with the Directive. -/
def useRuleAllowed : UseRule → Bool
  | .sensitiveAreas => true
  | .userProtection m => !m

/-! ## Emergency procedures (Arts. 17a to 17c) -/

/-- Art. 17a(1) to (3): the conditions of the emergency procedures. -/
structure Emergency where
  /-- Art. 17a(1): implementing act under Art. 28 of Regulation (EU) 2024/2747. -/
  implementingAct : Bool
  /-- Art. 17a(2): the equipment is designated as crisis-relevant goods. -/
  crisisRelevant : Bool
  /-- Art. 17a(3): the internal market emergency mode is active. -/
  modeActive : Bool
  /-- Art. 17c(6)(c): the last day of the emergency mode. -/
  modeLastDay : Date

/-- Art. 17a(1) to (3): the emergency procedures apply. -/
def Emergency.applies (em : Emergency) : Bool :=
  em.implementingAct && em.crisisRelevant && em.modeActive

/-- Art. 17b(1) and (2): notified bodies prioritise equipment subject to a procedure with a
    notified body, which is all Art. 12 equipment. -/
def prioritised (em : Emergency) (e : Equipment) : Bool := em.applies && category e == .noiseLimits

/-- Art. 17c(1) and (6): a national authorisation without a notified body. -/
structure CrisisAuthorisation where
  /-- Art. 17c(1): duly justified request from an economic operator. -/
  justifiedRequest : Bool
  /-- Art. 17c(1): compliance with the noise requirements demonstrated. -/
  complianceDemonstrated : Bool
  /-- Art. 17c(6)(a), (b), (d) and (e): the other mandatory content. -/
  mandatoryContent : Bool
  /-- Art. 17c(6)(c): the end date of validity. -/
  endDate : Date

/-- Art. 17c(1) and (6)(c): the authorisation is lawful (Art. 12 equipment only, end date not
    beyond the last day of the emergency mode). -/
def CrisisAuthorisation.lawful (a : CrisisAuthorisation) (em : Emergency) (e : Equipment) :
    Bool :=
  em.applies && category e == .noiseLimits && a.justifiedRequest && a.complianceDemonstrated
    && a.mandatoryContent && decide (a.endDate ≤ em.modeLastDay)

/-- Art. 17c(2) and (4): the authorisation is valid in the authorising Member State, in those
    that recognised it, or everywhere once an implementing act extends it. -/
def authorisationValidIn (issuing : String) (recognisedBy : List String) (unionExtension : Bool)
    (ms : String) : Bool :=
  unionExtension || ms == issuing || recognisedBy.contains ms

/-- Arts. 17c(7) and 17a(3): authorised equipment does not bear the CE marking, during and after
    the emergency mode. -/
def mayBearCE (underCrisisAuthorisation : Bool) : Bool := !underCrisisAuthorisation

/-- Art. 17c(1): marking-only equipment cannot be authorised. -/
theorem crisis_only_art12 (a : CrisisAuthorisation) (em : Emergency) (e : Equipment)
    (h : category e = .markingOnly) : a.lawful em e = false := by
  simp [CrisisAuthorisation.lawful, h]

/-- Art. 17a(3): without the emergency mode no authorisation is lawful. -/
theorem crisis_needs_mode (a : CrisisAuthorisation) (em : Emergency) (e : Equipment)
    (h : em.modeActive = false) : a.lawful em e = false := by
  simp [CrisisAuthorisation.lawful, Emergency.applies, h]

/-! ## Witnesses -/

/-- Art. 12: a tracked 20 kW excavator (non-vacuity witness). -/
def excavator20 : Equipment := { item := .excavator, powerW := 20000, running := .tracks }

/-- Arts. 4 and 12: a compliant placing of the excavator in 2026 (Stage II: 80 + 11 lg 20 =
    94.3, so 94 dB). -/
def excavatorPlacing : Placing :=
  { equipment := excavator20, date := ⟨2026, 6, 1⟩, measured := 92, guaranteed := 94,
    procedure := .fullQualityAssurance, marking := { shownLevel := some 94 },
    declaration := requiredItems false }

/-- Arts. 4 and 12: the witness may be placed on the market. -/
theorem excavatorPlacing_ok : excavatorPlacing.mayPlace = true := by decide

/-- Art. 12 counterexample: the permissible level is not monotone in power. A 10 kW welding
    generator (98 + lg 10 = 99, Stage I) is allowed more than an 11 kW one (97 + lg 11 = 98.04). -/
theorem generator_not_monotone :
    permissibleLevel { item := .weldingGenerator, elPowerW := 10000 } ⟨2004, 1, 1⟩ = some 99 ∧
      permissibleLevel { item := .weldingGenerator, elPowerW := 11000 } ⟨2004, 1, 1⟩ = some 98 := by
  decide

/-- Art. 24 of 32000L0014: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art24Addressees : List String := ["Member States"]

end EuLaw.Environment.OutdoorNoise

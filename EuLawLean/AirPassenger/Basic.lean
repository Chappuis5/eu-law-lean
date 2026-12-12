import EuLawLean.Time.Calendar
/-!
# Air passenger rights: shared vocabulary

Types shared by Regulation (EC) No 261/2004 and its recast, Regulation (EU) 2026/2202.

Units: distances in kilometres, times and delays in minutes, money in whole euros.
-/

namespace EuLaw.AirPassenger

/-- Great-circle distance of the flight, in kilometres (Art. 7(4) of Reg. 261/2004). -/
abbrev Km := Nat

/-- A duration in minutes. -/
abbrev Minutes := Nat

/-- An amount in euros. -/
abbrev Euros := Nat

/-- Hours to minutes. -/
def hours (h : Nat) : Minutes := 60 * h

/-- Where an airport is, for the purpose of the scope rules (Art. 3). -/
inductive Location where
  | memberState
  | thirdCountry
  deriving DecidableEq, Repr

/-- The disruption suffered by the passenger. -/
inductive Disruption where
  /-- Arrival at the final destination later than scheduled, by `arrivalDelay` minutes. -/
  | delay (arrivalDelay : Minutes)
  /-- Cancellation, notified `noticeDays` days before departure. If a rerouting was offered,
      `reroute` gives how many minutes earlier it departs and how many minutes later it arrives
      than the original flight. -/
  | cancellation (noticeDays : Nat) (reroute : Option (Minutes × Minutes))
  /-- Denied boarding against the passenger's will. -/
  | deniedBoarding
  deriving Repr

/-- The facts of a case, as far as compensation is concerned. -/
structure Flight where
  departure : Location
  arrival : Location
  /-- The operating carrier is a Community (EU) carrier. -/
  euCarrier : Bool
  distance : Km
  deriving Repr

/-- Both airports are in Member States (derived, so it cannot contradict the airports). -/
def Flight.intraEU (f : Flight) : Bool :=
  f.departure == .memberState && f.arrival == .memberState

/-! ### Art. 19 of 32004R0261: entry into force -/

/-- Art. 19 of 32004R0261: entry into force on 17 February 2005, that is 17 February 2005. -/
def art19EntryIntoForce : EuLaw.Time.Date := ⟨2005, 2, 17⟩

/-! ### Art. 18 of 32004R0261: repeal -/

/-- Art. 18 of 32004R0261: Regulation (EEC) No 295/91 is repealed. -/
def art18Repealed : String := "Regulation (EEC) No 295/91"

end EuLaw.AirPassenger

import IndiaLaw.Acts.Rules.CinematographAct1952.Rules.R1

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.CinematographAct1952

def all : List Rule := rulesR1

theorem rule_phrases : all.length = 127 := by decide +kernel

theorem count_power : count all .power = 42 := by decide +kernel
theorem count_duty : count all .duty = 39 := by decide +kernel
theorem count_prohibition : count all .prohibition = 17 := by decide +kernel
theorem count_right : count all .right = 0 := by decide +kernel
theorem count_definition : count all .definition = 17 := by decide +kernel
theorem count_establishes : count all .establishes = 3 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 9 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 18 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 2 := by decide +kernel
theorem powers_court : powersOf all .court = 1 := by decide +kernel
theorem powers_whoever : powersOf all .whoever = 1 := by decide +kernel
theorem powers_policeOfficer : powersOf all .policeOfficer = 1 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 16 := by decide +kernel

end IndiaLaw.Acts.Rules.CinematographAct1952

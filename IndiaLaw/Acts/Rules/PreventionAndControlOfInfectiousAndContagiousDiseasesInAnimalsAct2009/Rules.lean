import IndiaLaw.Acts.Rules.PreventionAndControlOfInfectiousAndContagiousDiseasesInAnimalsAct2009.Rules.R1

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.PreventionAndControlOfInfectiousAndContagiousDiseasesInAnimalsAct2009

def all : List Rule := rulesR1

theorem rule_phrases : all.length = 160 := by decide +kernel

theorem count_power : count all .power = 37 := by decide +kernel
theorem count_duty : count all .duty = 84 := by decide +kernel
theorem count_prohibition : count all .prohibition = 6 := by decide +kernel
theorem count_right : count all .right = 0 := by decide +kernel
theorem count_definition : count all .definition = 28 := by decide +kernel
theorem count_establishes : count all .establishes = 0 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 5 := by decide +kernel

theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 7 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 5 := by decide +kernel
theorem powers_whoever : powersOf all .whoever = 1 := by decide +kernel
theorem powers_government : powersOf all .government = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 12 := by decide +kernel

end IndiaLaw.Acts.Rules.PreventionAndControlOfInfectiousAndContagiousDiseasesInAnimalsAct2009

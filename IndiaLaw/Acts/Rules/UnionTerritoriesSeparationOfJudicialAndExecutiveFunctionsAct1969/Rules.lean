import IndiaLaw.Acts.Rules.UnionTerritoriesSeparationOfJudicialAndExecutiveFunctionsAct1969.Rules.R1

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.UnionTerritoriesSeparationOfJudicialAndExecutiveFunctionsAct1969

def all : List Rule := rulesR1

theorem rule_phrases : all.length = 249 := by decide +kernel

theorem count_power : count all .power = 69 := by decide +kernel
theorem count_duty : count all .duty = 170 := by decide +kernel
theorem count_prohibition : count all .prohibition = 3 := by decide +kernel
theorem count_right : count all .right = 0 := by decide +kernel
theorem count_definition : count all .definition = 6 := by decide +kernel
theorem count_establishes : count all .establishes = 1 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 0 := by decide +kernel

theorem powers_highCourt : powersOf all .highCourt = 15 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 11 := by decide +kernel
theorem powers_chiefJudicialMagistrate : powersOf all .chiefJudicialMagistrate = 8 := by decide +kernel
theorem powers_districtMagistrate : powersOf all .districtMagistrate = 7 := by decide +kernel
theorem powers_magistrate : powersOf all .magistrate = 4 := by decide +kernel
theorem powers_judicialMagistrate : powersOf all .judicialMagistrate = 4 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 101 := by decide +kernel

end IndiaLaw.Acts.Rules.UnionTerritoriesSeparationOfJudicialAndExecutiveFunctionsAct1969

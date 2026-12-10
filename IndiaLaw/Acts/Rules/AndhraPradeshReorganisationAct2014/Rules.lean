import IndiaLaw.Acts.Rules.AndhraPradeshReorganisationAct2014.Rules.R1
import IndiaLaw.Acts.Rules.AndhraPradeshReorganisationAct2014.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.AndhraPradeshReorganisationAct2014

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 433 := by decide +kernel

theorem count_power : count all .power = 33 := by decide +kernel
theorem count_duty : count all .duty = 324 := by decide +kernel
theorem count_prohibition : count all .prohibition = 11 := by decide +kernel
theorem count_right : count all .right = 7 := by decide +kernel
theorem count_definition : count all .definition = 43 := by decide +kernel
theorem count_establishes : count all .establishes = 10 := by decide +kernel
theorem count_saving : count all .saving = 5 := by decide +kernel
theorem count_penalty : count all .penalty = 0 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 12 := by decide +kernel
theorem powers_state : powersOf all .state = 4 := by decide +kernel
theorem powers_president : powersOf all .president = 3 := by decide +kernel
theorem powers_electionCommission : powersOf all .electionCommission = 2 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 2 := by decide +kernel
theorem powers_councilOfStates : powersOf all .councilOfStates = 2 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 113 := by decide +kernel

end IndiaLaw.Acts.Rules.AndhraPradeshReorganisationAct2014

import IndiaLaw.Acts.Rules.UttarPradeshReorganisationAct2000.Rules.R1
import IndiaLaw.Acts.Rules.UttarPradeshReorganisationAct2000.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.UttarPradeshReorganisationAct2000

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 319 := by decide +kernel

theorem count_power : count all .power = 30 := by decide +kernel
theorem count_duty : count all .duty = 209 := by decide +kernel
theorem count_prohibition : count all .prohibition = 13 := by decide +kernel
theorem count_right : count all .right = 8 := by decide +kernel
theorem count_definition : count all .definition = 45 := by decide +kernel
theorem count_establishes : count all .establishes = 7 := by decide +kernel
theorem count_saving : count all .saving = 6 := by decide +kernel
theorem count_penalty : count all .penalty = 1 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 12 := by decide +kernel
theorem powers_president : powersOf all .president = 2 := by decide +kernel
theorem powers_government : powersOf all .government = 2 := by decide +kernel
theorem powers_councilOfStates : powersOf all .councilOfStates = 2 := by decide +kernel
theorem powers_electionCommission : powersOf all .electionCommission = 1 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 85 := by decide +kernel

end IndiaLaw.Acts.Rules.UttarPradeshReorganisationAct2000

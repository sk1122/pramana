import IndiaLaw.Acts.Rules.JammuAndKashmirReorganisationAct2019.Rules.R1
import IndiaLaw.Acts.Rules.JammuAndKashmirReorganisationAct2019.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.JammuAndKashmirReorganisationAct2019

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 467 := by decide +kernel

theorem count_power : count all .power = 42 := by decide +kernel
theorem count_duty : count all .duty = 337 := by decide +kernel
theorem count_prohibition : count all .prohibition = 32 := by decide +kernel
theorem count_right : count all .right = 8 := by decide +kernel
theorem count_definition : count all .definition = 34 := by decide +kernel
theorem count_establishes : count all .establishes = 10 := by decide +kernel
theorem count_saving : count all .saving = 3 := by decide +kernel
theorem count_penalty : count all .penalty = 1 := by decide +kernel

theorem powers_legislativeAssembly : powersOf all .legislativeAssembly = 10 := by decide +kernel
theorem powers_unionTerritory : powersOf all .unionTerritory = 6 := by decide +kernel
theorem powers_lieutenantGovernor : powersOf all .lieutenantGovernor = 6 := by decide +kernel
theorem powers_president : powersOf all .president = 5 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 3 := by decide +kernel
theorem powers_electionCommission : powersOf all .electionCommission = 2 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 147 := by decide +kernel

end IndiaLaw.Acts.Rules.JammuAndKashmirReorganisationAct2019

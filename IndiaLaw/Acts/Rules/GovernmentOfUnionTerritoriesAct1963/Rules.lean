import IndiaLaw.Acts.Rules.GovernmentOfUnionTerritoriesAct1963.Rules.R1
import IndiaLaw.Acts.Rules.GovernmentOfUnionTerritoriesAct1963.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.GovernmentOfUnionTerritoriesAct1963

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 287 := by decide +kernel

theorem count_power : count all .power = 28 := by decide +kernel
theorem count_duty : count all .duty = 192 := by decide +kernel
theorem count_prohibition : count all .prohibition = 31 := by decide +kernel
theorem count_right : count all .right = 8 := by decide +kernel
theorem count_definition : count all .definition = 17 := by decide +kernel
theorem count_establishes : count all .establishes = 10 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 1 := by decide +kernel

theorem powers_administrator : powersOf all .administrator = 6 := by decide +kernel
theorem powers_unionTerritory : powersOf all .unionTerritory = 6 := by decide +kernel
theorem powers_legislativeAssembly : powersOf all .legislativeAssembly = 5 := by decide +kernel
theorem powers_president : powersOf all .president = 4 := by decide +kernel
theorem powers_electionCommission : powersOf all .electionCommission = 3 := by decide +kernel
theorem powers_person : powersOf all .person = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 116 := by decide +kernel

end IndiaLaw.Acts.Rules.GovernmentOfUnionTerritoriesAct1963

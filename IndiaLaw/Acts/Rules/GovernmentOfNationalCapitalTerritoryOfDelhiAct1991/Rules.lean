import IndiaLaw.Acts.Rules.GovernmentOfNationalCapitalTerritoryOfDelhiAct1991.Rules.R1

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.GovernmentOfNationalCapitalTerritoryOfDelhiAct1991

def all : List Rule := rulesR1

theorem rule_phrases : all.length = 249 := by decide +kernel

theorem count_power : count all .power = 29 := by decide +kernel
theorem count_duty : count all .duty = 149 := by decide +kernel
theorem count_prohibition : count all .prohibition = 30 := by decide +kernel
theorem count_right : count all .right = 5 := by decide +kernel
theorem count_definition : count all .definition = 29 := by decide +kernel
theorem count_establishes : count all .establishes = 6 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 1 := by decide +kernel

theorem powers_legislativeAssembly : powersOf all .legislativeAssembly = 8 := by decide +kernel
theorem powers_lieutenantGovernor : powersOf all .lieutenantGovernor = 8 := by decide +kernel
theorem powers_president : powersOf all .president = 4 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 2 := by decide +kernel
theorem powers_person : powersOf all .person = 1 := by decide +kernel
theorem powers_electionCommission : powersOf all .electionCommission = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 64 := by decide +kernel

end IndiaLaw.Acts.Rules.GovernmentOfNationalCapitalTerritoryOfDelhiAct1991

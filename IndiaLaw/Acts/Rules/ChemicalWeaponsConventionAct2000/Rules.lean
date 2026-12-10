import IndiaLaw.Acts.Rules.ChemicalWeaponsConventionAct2000.Rules.R1
import IndiaLaw.Acts.Rules.ChemicalWeaponsConventionAct2000.Rules.R2
import IndiaLaw.Acts.Rules.ChemicalWeaponsConventionAct2000.Rules.R3
import IndiaLaw.Acts.Rules.ChemicalWeaponsConventionAct2000.Rules.R4
import IndiaLaw.Acts.Rules.ChemicalWeaponsConventionAct2000.Rules.R5
import IndiaLaw.Acts.Rules.ChemicalWeaponsConventionAct2000.Rules.R6
import IndiaLaw.Acts.Rules.ChemicalWeaponsConventionAct2000.Rules.R7

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.ChemicalWeaponsConventionAct2000

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3 ++ rulesR4 ++ rulesR5 ++ rulesR6 ++ rulesR7

theorem rule_phrases : all.length = 1549 := by decide +kernel

theorem count_power : count all .power = 159 := by decide +kernel
theorem count_duty : count all .duty = 1111 := by decide +kernel
theorem count_prohibition : count all .prohibition = 87 := by decide +kernel
theorem count_right : count all .right = 74 := by decide +kernel
theorem count_definition : count all .definition = 90 := by decide +kernel
theorem count_establishes : count all .establishes = 5 := by decide +kernel
theorem count_saving : count all .saving = 4 := by decide +kernel
theorem count_penalty : count all .penalty = 19 := by decide +kernel

theorem powers_state : powersOf all .state = 52 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 9 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 4 := by decide +kernel
theorem powers_person : powersOf all .person = 2 := by decide +kernel
theorem powers_magistrate : powersOf all .magistrate = 1 := by decide +kernel
theorem powers_court : powersOf all .court = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 17 := by decide +kernel

end IndiaLaw.Acts.Rules.ChemicalWeaponsConventionAct2000

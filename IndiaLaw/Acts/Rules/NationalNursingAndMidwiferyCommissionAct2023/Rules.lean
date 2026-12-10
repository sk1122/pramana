import IndiaLaw.Acts.Rules.NationalNursingAndMidwiferyCommissionAct2023.Rules.R1
import IndiaLaw.Acts.Rules.NationalNursingAndMidwiferyCommissionAct2023.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.NationalNursingAndMidwiferyCommissionAct2023

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 317 := by decide +kernel

theorem count_power : count all .power = 56 := by decide +kernel
theorem count_duty : count all .duty = 186 := by decide +kernel
theorem count_prohibition : count all .prohibition = 16 := by decide +kernel
theorem count_right : count all .right = 8 := by decide +kernel
theorem count_definition : count all .definition = 42 := by decide +kernel
theorem count_establishes : count all .establishes = 8 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 1 := by decide +kernel

theorem powers_commission : powersOf all .commission = 19 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 10 := by decide +kernel
theorem powers_person : powersOf all .person = 6 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 2 := by decide +kernel
theorem powers_president : powersOf all .president = 1 := by decide +kernel
theorem powers_state : powersOf all .state = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 52 := by decide +kernel

end IndiaLaw.Acts.Rules.NationalNursingAndMidwiferyCommissionAct2023

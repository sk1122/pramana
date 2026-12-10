import IndiaLaw.Acts.Rules.MerchantShippingAct2025.Rules.R1
import IndiaLaw.Acts.Rules.MerchantShippingAct2025.Rules.R2
import IndiaLaw.Acts.Rules.MerchantShippingAct2025.Rules.R3
import IndiaLaw.Acts.Rules.MerchantShippingAct2025.Rules.R4
import IndiaLaw.Acts.Rules.MerchantShippingAct2025.Rules.R5
import IndiaLaw.Acts.Rules.MerchantShippingAct2025.Rules.R6

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.MerchantShippingAct2025

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3 ++ rulesR4 ++ rulesR5 ++ rulesR6

theorem rule_phrases : all.length = 1273 := by decide +kernel

theorem count_power : count all .power = 321 := by decide +kernel
theorem count_duty : count all .duty = 606 := by decide +kernel
theorem count_prohibition : count all .prohibition = 118 := by decide +kernel
theorem count_right : count all .right = 26 := by decide +kernel
theorem count_definition : count all .definition = 160 := by decide +kernel
theorem count_establishes : count all .establishes = 8 := by decide +kernel
theorem count_saving : count all .saving = 8 := by decide +kernel
theorem count_penalty : count all .penalty = 26 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 102 := by decide +kernel
theorem powers_person : powersOf all .person = 42 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 8 := by decide +kernel
theorem powers_state : powersOf all .state = 5 := by decide +kernel
theorem powers_court : powersOf all .court = 5 := by decide +kernel
theorem powers_government : powersOf all .government = 4 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 80 := by decide +kernel

end IndiaLaw.Acts.Rules.MerchantShippingAct2025

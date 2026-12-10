import IndiaLaw.Acts.Rules.TripuraLandRevenueAndLandReformsAct1960.Rules.R1
import IndiaLaw.Acts.Rules.TripuraLandRevenueAndLandReformsAct1960.Rules.R2
import IndiaLaw.Acts.Rules.TripuraLandRevenueAndLandReformsAct1960.Rules.R3

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.TripuraLandRevenueAndLandReformsAct1960

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3

theorem rule_phrases : all.length = 624 := by decide +kernel

theorem count_power : count all .power = 136 := by decide +kernel
theorem count_duty : count all .duty = 367 := by decide +kernel
theorem count_prohibition : count all .prohibition = 40 := by decide +kernel
theorem count_right : count all .right = 20 := by decide +kernel
theorem count_definition : count all .definition = 44 := by decide +kernel
theorem count_establishes : count all .establishes = 3 := by decide +kernel
theorem count_saving : count all .saving = 2 := by decide +kernel
theorem count_penalty : count all .penalty = 12 := by decide +kernel

theorem powers_administrator : powersOf all .administrator = 25 := by decide +kernel
theorem powers_person : powersOf all .person = 11 := by decide +kernel
theorem powers_government : powersOf all .government = 4 := by decide +kernel
theorem powers_witness : powersOf all .witness = 1 := by decide +kernel
theorem powers_union : powersOf all .union = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 20 := by decide +kernel

end IndiaLaw.Acts.Rules.TripuraLandRevenueAndLandReformsAct1960

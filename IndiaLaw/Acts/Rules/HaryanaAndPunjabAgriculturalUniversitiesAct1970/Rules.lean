import IndiaLaw.Acts.Rules.HaryanaAndPunjabAgriculturalUniversitiesAct1970.Rules.R1
import IndiaLaw.Acts.Rules.HaryanaAndPunjabAgriculturalUniversitiesAct1970.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.HaryanaAndPunjabAgriculturalUniversitiesAct1970

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 255 := by decide +kernel

theorem count_power : count all .power = 27 := by decide +kernel
theorem count_duty : count all .duty = 184 := by decide +kernel
theorem count_prohibition : count all .prohibition = 12 := by decide +kernel
theorem count_right : count all .right = 4 := by decide +kernel
theorem count_definition : count all .definition = 19 := by decide +kernel
theorem count_establishes : count all .establishes = 9 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 0 := by decide +kernel

theorem powers_government : powersOf all .government = 3 := by decide +kernel
theorem powers_person : powersOf all .person = 1 := by decide +kernel
theorem powers_president : powersOf all .president = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 11 := by decide +kernel

end IndiaLaw.Acts.Rules.HaryanaAndPunjabAgriculturalUniversitiesAct1970

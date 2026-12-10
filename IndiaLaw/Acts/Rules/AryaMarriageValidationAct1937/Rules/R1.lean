import IndiaLaw.Acts.Rules.AryaMarriageValidationAct1937.RuleKinds

namespace IndiaLaw.Acts.Rules.AryaMarriageValidationAct1937
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Arya Marriage Validation Act, 1937. 2 3 (2) It extends to the whole of India except the territories which, immediately before the 1st November, 1956, were comprised in Part B States and applies also to citizens of India wherever they may be."
def R1_s2 : T := txt!"Notwithstanding any provision of Hindu Law, usage or custom to the contrary no marriage contracted whether before or after the commencement of this Act between two persons being at the time of the marriage Arya Samajists shall be invalid or shall be deemed over to have been invalid by reason only of the fact that the parties at any time belonged to different castes or different sub-castes of Hindus or that either or both of the parties at any time before the marriage belonged to a religion other than Hinduism. ———————"

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 164, txt!"persons being at the time of the marriage Arya Samajists shall", txt!"shall", .duty, .person, .nobody, 1⟩,
  ⟨R1_s2, 241, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.AryaMarriageValidationAct1937

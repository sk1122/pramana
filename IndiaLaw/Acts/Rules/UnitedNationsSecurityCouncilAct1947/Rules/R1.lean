import IndiaLaw.Acts.Rules.UnitedNationsSecurityCouncilAct1947.RuleKinds

namespace IndiaLaw.Acts.Rules.UnitedNationsSecurityCouncilAct1947
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the United Nations (Security Council) Act, 1947."
def R1_s2 : T := txt!"If, under Article 41 of the Charter of the United Nations signed at San Francisco on the 26th day of June 1945 the Security Council of the United Nations calls upon the Central Government to apply any measures, not involving the use of armed force, to give effect to any decision of that Council, the Central Government may, by order published in the Official Gazette, make such provisions (including provisions having extra-territorial operation) as appear to it necessary or expedient for enabling those measures to be effectively applied, and without prejudice to the generality of the foregoing power, provision may be made for the punishment of persons offending against the order."

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 297, txt!"the Central Government may", txt!"may", .power, .centralGovernment, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.UnitedNationsSecurityCouncilAct1947

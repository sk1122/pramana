import IndiaLaw.Acts.Rules.SikhGurdwarasSupplementaryAct1925.RuleKinds

namespace IndiaLaw.Acts.Rules.SikhGurdwarasSupplementaryAct1925
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Sikh Gurdwaras (Supplementary- ) Act, 1925. 1 2 3 (2) It shall come into force on the date appointed by the (State Government), under sub-section (3) of section 1 of the Sikh Gurdwaras Act, 1925."
def R1_s2 : T := txt!"The Sikh Gurdwaras Act, 1925 (hereinafter referred to as the said Act), shall so far as it adds to or takes from the jurisdiction of the High Court of (Punjab) or prescribes the procedure of the said Court, be as valid as if it had been passed by the Indian Legislature."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .governmentOfTheState, 1⟩,
  ⟨R1_s1, 88, txt!"shall", txt!"shall", .duty, .nobody, .governmentOfTheState, 1⟩,
  ⟨R1_s2, 72, txt!"shall", txt!"shall", .duty, .nobody, .highCourt, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.SikhGurdwarasSupplementaryAct1925

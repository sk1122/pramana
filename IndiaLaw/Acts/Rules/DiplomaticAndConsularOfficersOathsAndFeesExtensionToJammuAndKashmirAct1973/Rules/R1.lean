import IndiaLaw.Acts.Rules.DiplomaticAndConsularOfficersOathsAndFeesExtensionToJammuAndKashmirAct1973.RuleKinds

namespace IndiaLaw.Acts.Rules.DiplomaticAndConsularOfficersOathsAndFeesExtensionToJammuAndKashmirAct1973
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Diplomatic and Consular Officers (Oaths and Fees) (Extension to Jammu and Kashmir) Act, 1973. (2) It shall come into force at once."
def R1_s2 : T := txt!"The Diplomatic and Consular Officers (Oaths and Fees) Act, 1948 (hereinafter referred to as the principal Act) is hereby extended to, and shall come into force in, and in relation to, the State of Jammu and Kashmir* and accordingly,— (a) the provisions of the principal Act and the rules made thereunder shall apply to and in relation to the State of Jammu and Kashmir* as they apply to and in relation to any other State; (b) clause (d) of section 2 of the principal Act shall be omitted. 3. Amendment of section 8. Rep. by the Repealing and Amending Act, 1978 (38 of 1978), s. 2 and the First Schedule (w.e.f. 26-11-1978). *. Vide Notification No. S.O. 3912 (E), dated 30th October, 2019, this Act is made applicable to the Union territory of Jammu and Kashmir and the Union territory of Ladakh."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s1, 132, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 138, txt!"shall", txt!"shall", .duty, .nobody, .state, 1⟩,
  ⟨R1_s2, 306, txt!"shall", txt!"shall", .duty, .nobody, .state, 1⟩,
  ⟨R1_s2, 474, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.DiplomaticAndConsularOfficersOathsAndFeesExtensionToJammuAndKashmirAct1973

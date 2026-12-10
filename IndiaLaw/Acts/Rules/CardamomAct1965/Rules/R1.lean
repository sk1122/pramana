import IndiaLaw.Acts.Rules.CardamomAct1965.RuleKinds

namespace IndiaLaw.Acts.Rules.CardamomAct1965
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Cardamom Act, 1965. (2) It extends to the whole of India: Provided that it shall not apply to the State of Jammu and Kashmir* except to the extent to which the provisions of this Act relate to the control of export of cardamom from India and import thereof into India. (3) It shall come into force on such date as the Central Government may, by notification in the Official Gazette, appoint: Provided that different dates may be appointed for different provisions of this Act."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s1, 106, txt!"shall not", txt!"shall not", .prohibition, .nobody, .state, 1⟩,
  ⟨R1_s1, 307, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.CardamomAct1965

import IndiaLaw.Acts.Rules.NationalRuralEmploymentGuaranteeExtensionToJammuAndKashmirAct2007.RuleKinds

namespace IndiaLaw.Acts.Rules.NationalRuralEmploymentGuaranteeExtensionToJammuAndKashmirAct2007
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the National Rural Employment Guarantee (Extension to Jammu and Kashmir*) Act, 2007. (2) It shall come into force on such date as the Central Government may, by notification in the Official Gazette, appoint; and different dates may be appointed for different areas in the State and any reference to the commencement of this Act shall be construed as a reference to the coming into force of that Act in such areas."
def R1_s2 : T := txt!"(1) The National Rural Employment Guarantee Act, 2005 (42 of 2005) (hereinafter referred to as the principal Act) and all rules, orders and schemes made thereunder by the Central Government are hereby extended to, and shall be in force in, the State of Jammu and Kashmir*. (2) With effect from the date of commencement of this Act, in the principal Act, in sub-section (2) of section 1, the words “except the State of Jammu and Kashmir*” shall be omitted."
def R1_s3 : T := txt!"Any reference in any Act mentioned in the principal Act to a law which is not in force in the State of Jammu and Kashmir* shall, in relation to that State, be construed as a reference to the corresponding law, if any, in force in that State. ______"

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s1, 119, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s1, 255, txt!"may", txt!"may", .power, .nobody, .state, 1⟩,
  ⟨R1_s1, 355, txt!"shall be construed", txt!"shall be construed", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 218, txt!"shall", txt!"shall", .duty, .nobody, .state, 1⟩,
  ⟨R1_s2, 407, txt!"the State of Jammu and Kashmir*” shall", txt!"shall", .duty, .state, .nobody, 1⟩,
  ⟨R1_s3, 90, txt!"the State of Jammu and Kashmir* shall", txt!"shall", .duty, .state, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.NationalRuralEmploymentGuaranteeExtensionToJammuAndKashmirAct2007

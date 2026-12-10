import IndiaLaw.Acts.Rules.PoliceAct1949.RuleKinds

namespace IndiaLaw.Acts.Rules.PoliceAct1949
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Police Act, 1949. (2) It extends to all the Union territories. (3) It shall come into force in a Union territory on such date as the Central Government may, by notification in the Official Gazette, appoint in this behalf for such territory."
def R1_s2 : T := txt!"In this Act “general police-district” means the general police-district constituted under section 3."
def R1_s3 : T := txt!"Notwithstanding anything contained in the Police Act, 1861 (5 of 1861), the Central Government may, by notification in the Official Gazette, constitute a general police-district embracing two or more Union territories."
def R1_s4 : T := txt!"The entire police establishment in a general police-district shall be one police force and shall consist of such number of officers and men and shall be constituted in such manner as the Central Government may, by order, direct."
def R1_s5 : T := txt!"(1) The superintendence of the police throughout a general police-district shall vest in, and be exercised by, the Central Government. (2) The administration of the said police force shall vest in an officer, appointed in this behalf by the Central Government, who shall exercise in respect of that police force such of the powers exercisable by an Inspector-General of Police under the Police Act, 1861 (5 of 1861), as the Central Government may, by notification in the Official Gazette, specify in this behalf."
def R1_s6 : T := txt!"Save as otherwise expressly provided in this Act, the provisions of the Police Act, 1861 (5 of 1861), shall apply to the police force constituted for the general police-district as if it were one police force constituted for a State, and members of the said police force shall have, in every part of any territory which is included in the general police-district, the same powers, duties and privileges, and shall be subject to the same liabilities, as they would have had, or would have been subject to, as police officers if they had formed a police establishment under one State Government."
def R1_s7 : T := txt!"Nothing in this Act shall be deemed to affect the provisions contained in the Delhi Special Police Establishment Act, 1946 (25 of 1946). into force in Pondicherry on 1-10-1963 vide Reg. 7 of 1963, s. 3 and First Schedule in respect of Dadra and Nagar Haveli (w.e.f. 1-7-1965) by Reg. 6 of 1963, s. 2 and Schedule and Lakshadweep vide Reg. 8 of 1965, s. 3 and Schedule (w.e.f. 1-10- 1967)."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .unionTerritory, 1⟩,
  ⟨R1_s1, 71, txt!"the Union territories. (3) It shall", txt!"shall", .duty, .unionTerritory, .centralGovernment, 1⟩,
  ⟨R1_s2, 42, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 72, txt!"the Central Government may", txt!"may", .power, .centralGovernment, .unionTerritory, 1⟩,
  ⟨R1_s4, 61, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s4, 91, txt!"shall consist of", txt!"shall consist of", .establishes, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s4, 144, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s5, 75, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s5, 111, txt!"the Central Government. (2) The administration of the said police force shall", txt!"shall", .duty, .centralGovernment, .nobody, 1⟩,
  ⟨R1_s5, 237, txt!"the Central Government, who shall", txt!"shall", .duty, .centralGovernment, .nobody, 1⟩,
  ⟨R1_s6, 102, txt!"shall", txt!"shall", .duty, .nobody, .state, 1⟩,
  ⟨R1_s6, 271, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s6, 408, txt!"shall", txt!"shall", .duty, .nobody, .policeOfficer, 1⟩,
  ⟨R1_s7, 0, txt!"Nothing in this Act shall", txt!"Nothing in this Act shall", .saving, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.PoliceAct1949

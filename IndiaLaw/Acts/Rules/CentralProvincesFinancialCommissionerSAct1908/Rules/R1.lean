import IndiaLaw.Acts.Rules.CentralProvincesFinancialCommissionerSAct1908.RuleKinds

namespace IndiaLaw.Acts.Rules.CentralProvincesFinancialCommissionerSAct1908
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Central Provinces Financial Commissioner’s Act, 1908; and (2) It shall come into force on such date as the Chief Commissioner, with the previous sanction of the Governor General in Council, may, by notification in the local official Gazette, direct."
def R1_s2 : T := txt!"(1) There shall be a Financial Commissioner for the Central Provinces. (2) The Chief Commissioner, with the previous sanction of the Governor General in Council, shall appoint, and may suspend or remove, the Financial Commissioner."
def R1_s3 : T := txt!"The Chief Commissioner, with the previous sanction of the Governor General in Council, may, by notification in the local official Gazette, assign to the Financial Commissioner, subject to such conditions and restrictions, if any, as the Chief Commissioner with the like sanction may prescribe, all or any powers or functions assigned to the Local Government or to the Chief Commissioner or to the Chief Revenue-authority or the Chief Controlling Revenue-authority by any enactment for the time being in force."
def R1_s4 : T := txt!"For section 5 and 6 of the Central Provinces Land-revenue Act, 1881 the following shall be substituted, namely:— “5. Revenue-officers.—There shall be the following classes of Revenue-officers, namely:— the Chief Commissioner, the Financial Commissioner, Commissioners, Deputy Commissioners, Assistant Commissioners, Tahsildars, Naib-tahsildars.” “6. Subordination of officers.—(1) The Chief Commissioner shall, in all revenue matters, be subject to the control of the Governor General in Council. (2) The Financial Commissioner shall be subject to the control of the Chief Commissioner. (3) All other Revenue-officers shall be subordinate to the Chief Commissioner and the Financial Commissioner; all Revenue-officers in a division shall be subordinate to the Commissioner of the division; and all Revenue-officers in a district shall be subordinate to the Deputy Commissioner of the district. (4) An officer in charge of a village-survey in a district which is not under settlement may be invested by the Chief Commissioner with the powers of a Revenue-officer of any class, and, when so invested, shall be subordinate to such officer or officers as the Chief Commissioner may direct.”"
def R1_s5 : T := txt!"In sections 17 and 25 of the said Act, after the words “Chief Commissioner”, wherever they occur, the words “or the Financial Commissioner” shall be added."
def R1_s6 : T := txt!"In sections 22, clause (c), and 23, clause (c), of the said Act, for the words “Chief Commissioner” the words “Financial Commissioner” shall be substituted. ________"

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s1, 98, txt!"shall", txt!"shall", .duty, .nobody, .governor, 1⟩,
  ⟨R1_s1, 190, txt!"the Governor General in Council, may", txt!"may", .power, .governor, .nobody, 1⟩,
  ⟨R1_s2, 4, txt!"There shall be", txt!"There shall be", .establishes, .nobody, .governor, 1⟩,
  ⟨R1_s2, 129, txt!"the Governor General in Council, shall", txt!"shall", .duty, .governor, .nobody, 1⟩,
  ⟨R1_s2, 181, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 54, txt!"the Governor General in Council, may", txt!"may", .power, .governor, .nobody, 1⟩,
  ⟨R1_s3, 279, txt!"may", txt!"may", .power, .nobody, .government, 1⟩,
  ⟨R1_s4, 82, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 141, txt!"There shall be", txt!"There shall be", .establishes, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 418, txt!"shall", txt!"shall", .duty, .nobody, .governor, 1⟩,
  ⟨R1_s4, 478, txt!"the Governor General in Council. (2) The Financial Commissioner shall", txt!"shall", .duty, .governor, .commission, 1⟩,
  ⟨R1_s4, 632, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 746, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 843, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 1113, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 148, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s6, 143, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.CentralProvincesFinancialCommissionerSAct1908

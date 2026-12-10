import IndiaLaw.Acts.Rules.CalcuttaPortPilotageAct1948.RuleKinds

namespace IndiaLaw.Acts.Rules.CalcuttaPortPilotageAct1948
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Calcutta Port (Pilotage) Act, 1948. (2) It shall come into force on such date as the Central Government may, by notification in the Official Gazette, appoint in this behalf."
def R1_s2 : T := txt!"In this Act, unless there is anything repugnant in the subject or context, — (a) “Appointed day” means the date on which this Act comes into force; (b) “Commissioners'' means the Commissioners for the Part of Calcutta incorporated under the Calcutta Port Act, 1890 (Ben, Act 3 of 1890); (c) “Hooghly area” means the part, of the Hooghly River extending from the Port of Calcutta to the sea to which section 31 of the Indian Ports Act, 1908 ( 15 of 1908), has been extended."
def R1_s3 : T := txt!"As from the appointed day it shall be the duty of the Commissioners to maintain pilots for the safe navigation of vessels in the Hooghly area and the Commissioners shall be bound to maintain a sufficient number of pilots for the purpose as may be prescribed by the Central Government from time to time."
def R1_s4 : T := txt!"No person shall be appointed to be a pilot by the Commissioners who is not for the time being authorised by the Central Government under the provisions of' the Indian Ports Act, 1908 (15 of 1908), to pilot vessels."
def R1_s5 : T := txt!"(1) The Commissioners may from time to time make rules— (a) For fixing and regulating the salaries, wages and allowances for pilot age to be received by the Pilots, and (b) For regulating the behaviour and conduct of pilots, and may enforce the observance of such rules by the imposition of pecuniary penalties not exceeding two hundred rupees for every breach thereof or by suspension or deprivation of appointment or otherwise, as to them may appear expedient: Provided that any such order made by the Commissioners shall, as respects any officer whose salary amounts to or exceeds one thousand rupees, be subject to the previous sanction of the Central Government. (2) No such rules shall take effect until they are approved by the Central Government and published in the Official Gazette."
def R1_s6 : T := txt!"As from the appointed day the Commissioners shall be entitled to levy fees for the pilot age of vessels in the Hooghly area at rates fixed under the Indian Ports Act, 1908 (15 of 1908)."
def R1_s7 : T := txt!"All fees for pilotage and all fines and penalties levied under this Act from pilot or other persons employed in the pilot service, except fines and penalties imposed by a Court, shall be accounted for and expended by the Commissioners in accordance with the provisions of section 36 of the Indian Ports Act, 1908 (15 of 1908)."
def R1_s9 : T := txt!"The Commissioners shall have the power, with the previous sanction of the Central Government, to apply any sum out of the moneys credited to the general account towards meeting deficits, if any, in the pilotage account maintained under section 36 of the Indian Ports Act, 1908 (15 of 1908) and to transfer the whole or part of the surplus funds, if any, in such pilot age account to the general account."
def R1_s10 : T := txt!"Section 18, 19, 24B, 29 to 34 (both inclusive), 47 to 54 (both inclusive), 55, 57, 58 and 69 to 80A (both inclusive) of the Calcutta Port Act, 1890 are hereby incorporated in this Act subject to the following modifications, namely:— (a) That the references in the said sections to the Calcutta Port Act, 1890 (Ben. Act 3 of 1890) shall be taken as references to this Act; (b) That in clause (b) of section 19, for the words “the tolls, dues, rates, rents and charges”, the words “the pilotage fees” shall be substituted; (c) That the proviso to sub-section (2) of section 30 shall be omitted; (d) That in sub-section (1) of section 34, the words “the Deputy Chairman or to” shall be omitted. (e) That sub-section (2) of section 34 shall be omitted. 11. Amendment of the Calcutta Pilots Act 12 of 1859 Rep. by the Repealing and Amending Act, 1950 (Act 35 of 1950), s. 2 and the First Schedule."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s1, 74, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s2, 103, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 318, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 26, txt!"it shall be the duty of", txt!"it shall be the duty of", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 164, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s4, 0, txt!"No person shall", txt!"No person shall", .prohibition, .person, .centralGovernment, 1⟩,
  ⟨R1_s5, 22, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 231, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 520, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s5, 674, txt!"No such rules shall", txt!"No such rules shall", .prohibition, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s6, 44, txt!"shall be entitled", txt!"shall be entitled", .right, .nobody, .nobody, 1⟩,
  ⟨R1_s7, 169, txt!"a Court, shall", txt!"shall", .duty, .court, .nobody, 1⟩,
  ⟨R1_s9, 18, txt!"shall have the power", txt!"shall have the power", .power, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s10, 332, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s10, 509, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s10, 585, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s10, 659, txt!"the Deputy Chairman or to” shall", txt!"shall", .duty, .deputyChairman, .nobody, 1⟩,
  ⟨R1_s10, 745, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.CalcuttaPortPilotageAct1948

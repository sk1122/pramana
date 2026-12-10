import IndiaLaw.Acts.Rules.DestructionOfRecordsAct1917.RuleKinds

namespace IndiaLaw.Acts.Rules.DestructionOfRecordsAct1917
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the Destruction of Records Act, 1917. 2 3 It extends to the whole of India except the territories which, immediately before the 1st November, 1956, were comprised in Part B States. STATE AMENDMENT Karnataka Amendment of section1 of Central Act V of 1917 .—In section 1 of the principal Act, after the expression “except the territories Which immediately before the 1st November 1956 were comprised in Part ‘B’ States”, the expression “other than the territories specified in clause (a) and clause (c) of sub-section (1) of section 7 of the States Reorganisation Act, 1956 (Central Act 37 of 1956)” shall be added. Vide Karnataka Act 3 of 1963, s. 3."
def R1_s3 : T := txt!"(1) The authorities hereinafter specified may, from time to time, make rules for the disposal, by destruction or otherwise, of such documents as ar e, in the opinion of the authority making the rules, not of sufficient public value to justify their preservation . (2) The authorities shall be— (a) in the case of documents in the possession or custody of a High Court or of the Courts of civil or criminal jurisdiction subordinate thereto, —the High Court; (b) in the case of documents in the possession or custody of Revenue Courts and officers,—the Chief Controlling Revenue-authority ; and (c) in the case of documents i n t he possessi on or custo dy of any other publi c offi cer, — (i) if the documents relate to purposes of a State, the State Government or any officer specially authorized in that behalf by t hat Government; (ii) in any other case, the Central Government or an officer specially authorized in that behalf by that Government. (3) Rules made under this section by any High Court or by a Chief Controlling Revenue-authority or by an officer specially authorized in that behalf by any State (w.e.f. 1-2-1965) to the Union territory of Lakshadweep (w.e.f. 1 -10-1967): vide Reg. 8 of 1965, s. 3 and Sch. and to the Union territory of Pondicherry by Act 26 of 1968, s. 3 and Sch. 3. Sub s . b y t h A. O . ( N o . 3) 19 56 , fo r “P a r t B S t a t s ”. 12 of 1922), s. 2 and Sch. s. 3. Government shall be subject to the previous approval of the State Government; and rules made by an officer specially authorized in that behalf by the Central Government shall be subject to the previous approval of the Central Government."
def R1_s4 : T := txt!"All rules and orders directing or authorising the destruction or other disposal of documents in the possession or custody of any public officer, heretofore made by a State Government, or with the approval of the State Government by any authority not empowered to make such rules under the Destruction of Records Act, 1879 (3 of 1879), shall be deemed to have had the force of law from the date on which they were made, and all such rules and orders now in force shall continue to have the force of law until they are superseded by rules made under this Act."
def R1_s5 : T := txt!"Nothing in this Act shall be deemed to authori se the destruction of any document which, under the provisions of any law for the time being in force, is to be kept and maintained."

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s1, 571, txt!"the States Reorganisation Act, 1956 (Central Act 37 of 1956)” shall", txt!"shall", .duty, .state, .nobody, 1⟩,
  ⟨R1_s3, 42, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 284, txt!"shall", txt!"shall", .duty, .nobody, .highCourt, 1⟩,
  ⟨R1_s3, 1418, txt!"Government shall", txt!"shall", .duty, .government, .governmentOfTheState, 1⟩,
  ⟨R1_s3, 1564, txt!"the Central Government shall", txt!"shall", .duty, .centralGovernment, .nobody, 1⟩,
  ⟨R1_s4, 208, txt!"the State Government by any authority not empowered to make such rules under the Destruction of Records Act, 1879 (3 of 1879), shall be deemed", txt!"shall be deemed", .definition, .governmentOfTheState, .nobody, 1⟩,
  ⟨R1_s4, 462, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 0, txt!"Nothing in this Act shall", txt!"Nothing in this Act shall", .saving, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.DestructionOfRecordsAct1917

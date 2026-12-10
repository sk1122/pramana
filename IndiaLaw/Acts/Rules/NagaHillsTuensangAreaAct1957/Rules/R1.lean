import IndiaLaw.Acts.Rules.NagaHillsTuensangAreaAct1957.RuleKinds

namespace IndiaLaw.Acts.Rules.NagaHillsTuensangAreaAct1957
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Naga Hills-Tuensang Area Act, 1957. (2) It shall come into force on such date as the Central Government may, by notification in the Official Gazette, appoint."
def R1_s2 : T := txt!"As from the commencement of this Act, there shall be formed a new administrative unit in the State of Assam by the name of Naga Hills-Tuensang Area comprising the tribal areas which at such commencement were known as the Naga Hills District and Tuensang Frontier Division of the North East Frontier Agency."
def R1_s3 : T := txt!"In the Sixth Schedule to the Constitution, in paragraph 20,— (a) after sub-paragraph (2A), the following sub-paragraph shall be inserted, namely:— “(2B) The Naga Hills-Tuensang Area shall comprise the areas which at the commencement of this Constitution were known as the Naga Hills District and the Naga Tribal Area.”; (b) in sub-paragraph (3), after the words “Administrative area”, the brackets and words “(other than the Naga Hills-Tuensang Area)” shall be inserted; (c) in Part A of the Table, item 4 shall be omitted; and (d) in Part B of the Table, for item 2, the following item shall be substituted, namely:— “2. The Naga Hills-Tuensang Area.”."
def R1_s4 : T := txt!"In the Delimitation of Parliamentary and Assembly Constituencies Order, 1956,— (a) in the First Schedule, in the entry in column 3 against serial No. 37, the words “Naga Hills”, shall be omitted; and (b) in the Second Schedule, in the Part relating to Assam, the heading “Naga Hills District” and all entries against serial Nos. 16, 17 and 18 shall be omitted."
def R1_s6 : T := txt!"Notwithstanding the alteration in the extent of the Autonomous Districts Parliamentary constituency in Assam effected by section 4, the sitting member of the House of the People representing that constituency shall be deemed to have been elected to the House of the People by that constituency as so altered."
def R1_s7 : T := txt!"The provisions of section 2 shall not be deemed to have effected any change in the areas to which any law in force immediately before the commencement of this Act extends or applies, and territorial references in any such law to the Naga Hills District, the Naga Tribal Area or the Tuensang Frontier Division shall, until otherwise provided by a competent legislature or other competent authority, continue to have the same meaning. Explanation.—In this section, law means any law, ordinance, regulation, order, bye-law, rule, scheme, notification or other instrument having the force of law in India or any part thereof. STATEMENT OF OBJECTS AND REASONS This Bill seeks to give effect to the proposal to create a new administrative unit consisting of the existing Naga Hills District, now being administered by the Government of Assam, and the Tuensang Frontier Division of the North East Frontier Agency which is being administered by the Governor of Assam as the agent of the President. This new unit to be named \"The Naga Hills Tuensang Area\" will be administered by the Governor as the agent of the President but will be distinct from the North East Frontier Administration. It is proposed to amend paragraph 20 of the Sixth Schedule to the Constitution and make certain consequential amendments of the Delimitation of Parliamentary and Assembly Constituencies Order, 1956, and the Representation of the People Act, 1950. Provision is made in clause 5 of the Bill for an additional nominated member in the Lok Sabha to represent the new unit. N EW D ELHI ; The 14th November, 1957. G. B. PANT."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s1, 74, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s2, 38, txt!"there shall be", txt!"there shall be", .establishes, .nobody, .state, 1⟩,
  ⟨R1_s3, 121, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 188, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 468, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 522, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 603, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 184, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 353, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s6, 154, txt!"the House of the People representing that constituency shall be deemed", txt!"shall be deemed", .definition, .houseOfThePeople, .nobody, 1⟩,
  ⟨R1_s7, 28, txt!"shall not", txt!"shall not", .prohibition, .nobody, .nobody, 1⟩,
  ⟨R1_s7, 309, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.NagaHillsTuensangAreaAct1957

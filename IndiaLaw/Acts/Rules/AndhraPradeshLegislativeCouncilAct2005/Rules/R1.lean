import IndiaLaw.Acts.Rules.AndhraPradeshLegislativeCouncilAct2005.RuleKinds

namespace IndiaLaw.Acts.Rules.AndhraPradeshLegislativeCouncilAct2005
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the Andhra Pradesh Legislative Council Act, 2005."
def R1_s2 : T := txt!"In this Act, unless the context otherwise requires, each of the words and expressions used herein and not defined but defined in the Representation of the People Act, 1950 (43 of 1950), shall have the same meaning as in that Act."
def R1_s3 : T := txt!"(1) As from such date as the President may by order appoint, there shall be a Legislative Council for the State of Andhra Pradesh; and as from that date, in sub-clause (a) of clause (1) of article 168, after the words “States of”, the words “Andhra Pradesh,”, shall be inserted. (2) In the said Council, there shall be 90 seats of which— (a) the numbers to be filled by persons elected by the electorates referred to in sub-clauses (a), (b) and (c) of clause (3) of article 171 shall be 31, 8 and 8 respectively; (b) the number to be filled by persons elected by the members of the Legislative Assembly of Andhra Pradesh in accordance with the provisions of sub-clause (d) of the said clause shall be 31; and (c) the number to be filled by persons nominated by the Governor of Andhra Pradesh in accordance with the provisions of sub-clause (e) of that clause shall be 12. (3) As soon as may be after the commencement of this Act, the President, after consultation with the Election Commission, shall, by order, determine— (a) the constituencies into which the State of Andhra Pradesh shall be divided for the purpose of elections to the said Council under each of the sub-clauses (a), (b) and (c) of clause (3) of article 171; (b) the extent of each constituency; and (c) the number of seats to be allotted to each constituency. (4) As soon as may be after such determination, steps shall be taken to constitute the said Council in accordance with the provisions of this Act, the Representation of the People Act, 1950 (43 of 1950) and the Representation of the People Act, 1951 (43 of 1951)."
def R1_s4 : T := txt!"In the Representation of the People Act, 1950,— (a) in the Third Schedule, before entry No. 2 relating to Bihar, the following entry shall be inserted, namely:— “1. Andhra Pradesh 90 31 8 8 31 12”; (b) in the Fourth Schedule, before the heading “B IHAR ”, the following heading and entries shall be inserted, namely:— “A NDHRA P RADESH 1. Municipal Corporations. 2. Municipalities. 3. Nagar Panchayats."
def R1_s8 : T := txt!"In section 15A of the Representation of the People Act, 1951, for the words and figures “under the Legislative Councils Act, 1957” (37of 1957), the words and figures “under the Andhra Pradesh Legislative Council Act, 2005” shall be substituted. STATEMENT OF OBJECTS AND REASONS Under article 169(1) of the Constitution, Parliament may, by law, provide for the creation of a Legislative Council in a State having no such Council, if the Legislative Assembly of the State passes a resolution to that effect by a majority of the total membership of the Assembly and by a majority of not less than two-thirds of the Members of the Assembly present and voting. The Legislative Assembly of the State of Andhra Pradesh passed a resolution on the 8th July, 2004 in terms of article 169(1) of the Constitution for the creation of Legislative Council in that State. It is accordingly proposed to provide for the creation of Legislative Council for the State of Andhra Pradesh. The said Council will have the same number of seats as it had when it was abolished by the Andhra Pradesh Legislative Council (Abolition) Act, 1985, with effect from the 1st June, 1985. 2. The Bill seeks to achieve the said objects and also provides for matters supplemental, incidental and consequential to the creation of such Council. N EW D ELHI ; H.R. BHARDWAJ. The 3rd December, 2004"

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .legislativeCouncil, 1⟩,
  ⟨R1_s2, 186, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 25, txt!"the President may by order appoint, there shall be", txt!"there shall be", .establishes, .president, .legislativeCouncil, 1⟩,
  ⟨R1_s3, 221, txt!"States of”, the words “Andhra Pradesh,”, shall", txt!"shall", .duty, .state, .person, 1⟩,
  ⟨R1_s3, 312, txt!"there shall be", txt!"there shall be", .establishes, .nobody, .person, 1⟩,
  ⟨R1_s3, 380, txt!"persons elected by the electorates referred to in sub-clauses (a), (b) and (c) of clause (3) of article 171 shall", txt!"shall", .duty, .person, .nobody, 1⟩,
  ⟨R1_s3, 588, txt!"the Legislative Assembly of Andhra Pradesh in accordance with the provisions of sub-clause (d) of the said clause shall", txt!"shall", .duty, .legislativeAssembly, .nobody, 1⟩,
  ⟨R1_s3, 771, txt!"the Governor of Andhra Pradesh in accordance with the provisions of sub-clause (e) of that clause shall", txt!"shall", .duty, .governor, .president, 1⟩,
  ⟨R1_s3, 979, txt!"the Election Commission, shall", txt!"shall", .duty, .electionCommission, .state, 1⟩,
  ⟨R1_s3, 1068, txt!"the State of Andhra Pradesh shall", txt!"shall", .duty, .state, .nobody, 1⟩,
  ⟨R1_s3, 1395, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 135, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 302, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s8, 198, txt!"Legislative Council Act, 2005” shall", txt!"shall", .duty, .legislativeCouncil, .parliament, 1⟩,
  ⟨R1_s8, 328, txt!"Parliament may", txt!"may", .power, .parliament, .legislativeCouncil, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.AndhraPradeshLegislativeCouncilAct2005

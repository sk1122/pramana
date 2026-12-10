import IndiaLaw.Acts.Rules.RailwaysEmploymentOfMembersOfTheArmedForcesAct1965.RuleKinds

namespace IndiaLaw.Acts.Rules.RailwaysEmploymentOfMembersOfTheArmedForcesAct1965
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Railways (Employment of Members of the Armed Forces) Act, 1965. (2) It extends to the whole of India."
def R1_s2 : T := txt!"Words and expressions used in this Act and defined in the Indian Railways Act, 1890 (9 of 1890), shall have the meanings respectively assigned to them in that Act."
def R1_s3 : T := txt!"(1) When any member of the Armed Forces of the Union is employed to assist a railway administration in connection with the service of a railway, then, whether such employment was before or is after the commencement of this Act,— (a) any provision of the Indian Railways Act, 1890 (9 of 1890), or of the rules made thereunder, which confers a power, status or immunity, or imposes a duty or liability, upon a railway servant, in connection with the working, use, management and maintenance of railways, shall be construed as conferring the same power, status or immunity or imposing the same duty or liability, as the case may be, upon such member of the Armed Forces of the Union when so employed; (b) the employment of a member of the Armed Forces of the Union, in addition to or in the place of any railway servant, shall not affect any liability that would have attached to the railway administration had such member been a railway servant. (2) Nothing in sub-section (1) shall be construed as making applicable to the members of the Armed Forces of the Union employed to assist a railway administration the provisions of Chapter VIA of the Indian Railways Act, 1890 (9 of 1890), or as derogating from any provision of a law regulating the governance, control and discipline of the members of the Armed Forces of the Union."
def R1_s4 : T := txt!"If at any time the whole of the working, management and maintenance of a railway, or of a specific portion or section of a railway, is assumed by the Armed Forces of the Union, the Central Government may notify the fact of such assumption in the Official Gazette, and thereupon, so long as such assumption continues, the Indian Railways Act, 1890(9 of 1890), shall cease to be applicable to the Railway or the portion or section of the Railway concerned."
def R1_s5 : T := txt!"(1) The Railways (Employment of Members of the Armed Forces) Ordinance, 1965 (Ord. 4 of 1965) is hereby repealed. (2) Notwithstanding such repeal, anything done or any action taken under the said Ordinance shall be deemed to have been done or taken under this Act as if this Act had commenced on the 29th day of September, 1965. STATEMENT OF OBJECTS AND REASONS In an emergency, occasions may arise when members of the Armed Forces have to be employed to assist the Railway administration in manning the Railways. The personnel so employed do not, however, fall within the definition of 'Railway servants' under the Indian Railways Act, 1890, even while actually working on Railways. It is, therefore, necessary to confer upon the members of the Armed Forces so employed the same powers, status and immunities, and impose upon. them the same liabilities, as are applicable to Railway savants under the Indian Railways Act, 1890. Sometimes even the whole of the working, management and maintenance of a Railway or specific portion or section of it, may have to be assumed exclusively by the Armed Forces. During the period of such assumption the Indian Railways Act, 1890 should not apply in respect of the Railway or portion or section of the Railways so taken over. The Bill, which closely follows the provisions contained in Ordinance 53 of 1942 (Since repealed by Act 2 of 1948), seeks to achieve the above objects. N EW D ELHI ; Y.B. CHAVAN. The 23rd September, 1965."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 97, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 504, txt!"shall be construed", txt!"shall be construed", .definition, .nobody, .union, 1⟩,
  ⟨R1_s3, 754, txt!"the Union, in addition to or in the place of any railway servant, shall not", txt!"shall not", .prohibition, .union, .nobody, 1⟩,
  ⟨R1_s3, 977, txt!"shall be construed", txt!"shall be construed", .definition, .nobody, .union, 1⟩,
  ⟨R1_s4, 177, txt!"the Central Government may", txt!"may", .power, .centralGovernment, .nobody, 1⟩,
  ⟨R1_s4, 359, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 206, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 389, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 1048, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.RailwaysEmploymentOfMembersOfTheArmedForcesAct1965

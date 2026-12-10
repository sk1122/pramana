import IndiaLaw.Acts.Rules.UnionTerritoriesDirectElectionToTheHouseOfThePeopleAct1965.RuleKinds

namespace IndiaLaw.Acts.Rules.UnionTerritoriesDirectElectionToTheHouseOfThePeopleAct1965
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the Union Territories (Direct Election to the House of the People) Act, 1965."
def R1_s2 : T := txt!"In this Act— (a) “parliamentary constituency” has the same meaning as in the Representation of the People Act, 1950 (43 of 1950); (b) “sitting member” means a person who immediately before the commencement of this Act is a member of the House of the People; (c) “Union territory” means any of the Union territories of the Andaman and Nicobar Islands, Lakshadweep and Dadra and Nagar Haveli."
def R1_s3 : T := txt!"At the next general election to the House of the People and thereafter, the seats allotted under section 3 of the Representation of the People Act, 1950 (43 of 1950) to the Union territories in the House of the People shall be seats to be filled by persons chosen by direct election and for that purpose each Union territory shall form one parliamentary constituency."
def R1_s6 : T := txt!"The sitting member representing each Union territory shall continue to represent that Union territory until the dissolution of the present House of the People and if before such dissolution the seat allotted to a Union territory in the House of the People becomes vacant it shall be filled by a person nominated by the President and that person shall represent the Union territory in the present House of the People until its dissolution. STATEMENT OF OBJECTS AND REASONS The Union territories of the Andaman and Nicobar Islands, the Laccadive, Minicoy and Amindivi Islands and Dadra and Nagar Haveli have been allotted one seat ends in the House of the People. Under the existing law, these seats are to be filled by persons nominated by the President. The Bill seeks to provide that at the next general election and there after as and when necessary these seats shall be filled by direct election. N EW D ELHI ; G.L. NANDA. The 11th March, 1965."

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .union, 1⟩,
  ⟨R1_s2, 161, txt!"means", txt!"means", .definition, .nobody, .person, 1⟩,
  ⟨R1_s2, 275, txt!"Union territory” means", txt!"means", .definition, .unionTerritory, .nobody, 1⟩,
  ⟨R1_s3, 194, txt!"the House of the People shall", txt!"shall", .duty, .houseOfThePeople, .person, 1⟩,
  ⟨R1_s3, 304, txt!"each Union territory shall", txt!"shall", .duty, .unionTerritory, .nobody, 1⟩,
  ⟨R1_s6, 32, txt!"each Union territory shall", txt!"shall", .duty, .unionTerritory, .houseOfThePeople, 1⟩,
  ⟨R1_s6, 232, txt!"the House of the People becomes vacant it shall", txt!"shall", .duty, .houseOfThePeople, .person, 1⟩,
  ⟨R1_s6, 338, txt!"person shall", txt!"shall", .duty, .person, .unionTerritory, 1⟩,
  ⟨R1_s6, 739, txt!"the President. The Bill seeks to provide that at the next general election and there after as and when necessary these seats shall", txt!"shall", .duty, .president, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.UnionTerritoriesDirectElectionToTheHouseOfThePeopleAct1965

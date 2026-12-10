import IndiaLaw.Acts.Rules.ArmedForcesEmergencyDutiesAct1947.RuleKinds

namespace IndiaLaw.Acts.Rules.ArmedForcesEmergencyDutiesAct1947
open IndiaLaw.Txt

def R1_s1 : T := txt!"* * * This Act may be called the Armed Forces (Emergency Duties) Act, 1947. * * * * * *"
def R1_s2 : T := txt!"(1) The Central Government may, by notification in the Official Gazette, declare any specified service in a State to be a service of vital importance to the community: Provided that such notification shall remain in force for one month in the first instance, but may be extended, from time to time, by a like notification. (2) Upon a declaration being made under sub-section (1) and until it is rescinded, it shall be the duty of every person subject to the Army Act, 1950 (46 of 1950) or the Air Force Act, 1950 (45 of 1950), 7 8 or * * * the Navy Act, 1957 (62 of 1957), to obey any command given by any superior officer in relation to employment upon or in connection with the service specified in the declaration; and every such command shall be deemed to be a lawful command within the meaning and for the purposes of the said Acts."
def R1_s3 : T := txt!"Every command given, alter the 30th day of September, 1946, and before the commencement of this Act, to any person referred to in sub-section (2) of section 2 by any superior officer in relation to employment upon or in connection with any such service as the central Government may, by notification in the Official Gazette, specify in his behalf, shall be deemed to have been a lawful command within the meaning and for the purposes of the Acts referred to in that sub-section, so, however, that no such person shall be punished by reason only of his not having obeyed any such command. 1. The Act was extended to the new Provinces and merged States by the Merged States (Laws) Act, 1949 (59 of 1949), s. 3 and Schedule to the States of Manipur, Tripura and Vindhya Pradesh by the Part C States (Laws) Act, 1950 (30 of 1950), s. 3, in Pondicherry on 1-10-1963 vide Reg. 8 of 1965, s. 3 and the Schedule I; to Lakshdeep (w.e.f.1-10-1987); vide Reg. 8 of 1965, s. 3 and Schedule, to Goa, Daman and Diu with modifications by Reg. 12 of 1962, s. 3 and the Schedule (w.e.f. 31-1- 1963) and in Dadra and Nagar Haveli (w.e.f. 1-7-1965) by Reg. 6 of 1963, s. 2 and the First Schedule. 3. The brackets and figure “(1)” omitted by Act 4 of 1948, s. 2. a Part B State any specified service in that State”."

def rulesR1 : List Rule := [
  ⟨R1_s1, 15, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 4, txt!"The Central Government may", txt!"may", .power, .centralGovernment, .state, 1⟩,
  ⟨R1_s2, 200, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 263, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 406, txt!"it shall be the duty of", txt!"it shall be the duty of", .duty, .person, .nobody, 1⟩,
  ⟨R1_s2, 741, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 268, txt!"Government may, by notification in the Official Gazette, specify in his behalf, shall be deemed", txt!"shall be deemed", .definition, .government, .person, 1⟩,
  ⟨R1_s3, 505, txt!"person shall be punished", txt!"shall be punished", .penalty, .person, .state, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.ArmedForcesEmergencyDutiesAct1947

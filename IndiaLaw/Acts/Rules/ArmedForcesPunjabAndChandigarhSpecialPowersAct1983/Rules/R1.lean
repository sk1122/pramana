import IndiaLaw.Acts.Rules.ArmedForcesPunjabAndChandigarhSpecialPowersAct1983.RuleKinds

namespace IndiaLaw.Acts.Rules.ArmedForcesPunjabAndChandigarhSpecialPowersAct1983
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Armed Forces (Punjab and Chandigarh) Special Powers Act, 1983. (2) It extends to the whole of the State of Punjab and the Union territory of Chandigarh. (3) It shall be deemed to have come into force on the 15th day of October, 1983."
def R1_s2 : T := txt!"In this Act, unless the context otherwise requires,— (a) “armed forces” means the military forces and the air forces operating as land forces, and includes any other armed forces of the Union so operating; (b) “disturbed area” means an area which is for the time being declared by notification under section 3 to be a disturbed area; (c) all other words and expressions used herein, but not defined and defined in the Air Force Act, 1950 (45 of 1950), or the Army Act, 1950 (46 of 1950), shall have the meanings respectively assigned to them in those Acts."
def R1_s4 : T := txt!"Any commissioned officer, warrant officer, non-commissioned officer or any other person of equivalent rank in the armed forces may, in a disturbed area,— (a) if he is of opinion that it is necessary so to do for the maintenance of public order, after giving such due warning as he may consider necessary, fire upon or otherwise use force, even to the causing of death, against any person who is acting in contravention of any law or order for the time being in force in the disturbed area prohibiting the assembly of five or more persons or the carrying of weapons or of things capable of being used as weapons or of fire-arms, ammunition or explosive substances; (b) if he is of opinion that it is necessary so to do, destroy any arms dump, prepared or fortified position or shelter from which armed attacks are made or likely to be made or are attempted to be made or any structure used as a training camp for armed volunteers or utilised as a hide-out by armed gangs or absconders wanted for any offence; (c) arrest, without warrant, any person who has committed a cognizable offence or against whom a reasonable suspicion exists that he has committed or is about to commit a cognizable offence and may use such force as may be necessary to effect the arrest; (d) enter and search, without warrant, any premises to make any such arrest as aforesaid or to recover any person believed to be wrongfully restrained or confined or any property reasonably suspected to be stolen property or any arms, ammunition or explosive substances believed to be unlawfully kept in such premises, and may for that purpose use such force as may be necessary, and seize any such property, arms, ammunition or explosive substances; (e) stop, search and seize any vehicle or vessel reasonably suspected to be carrying any person who is a proclaimed offender, or any person who has committed a non-cognizable offence, or against whom a reasonable suspicion exists that he has committed or is about to commit a non-cognizable offence, or any person who is carrying any arms, ammunition or explosive substance believed to be unlawfully held by him and may, for that purpose, use such force as may be necessary to effect such stoppage, search or seizure, as the case may be."
def R1_s5 : T := txt!"Every person making a search under this Act shall have the power to break open the lock of any door, almirah, safe, box, cupboard, drawer, package or other thing, if the key thereof is withheld."
def R1_s6 : T := txt!"Any person arrested and taken into custody under this Act and every property, arm, ammunition or explosive substance or any vehicle or vessel seized under this Act, shall be made over to the officer-in-charge of the nearest police station with the least possible delay, together with a report of the circumstances occasioning the arrest, or, as the case may be, occasioning the seizure of such property, arm, ammunition or explosive substance or any vehicle or vessel, as the case may be."
def R1_s7 : T := txt!"No prosecution, suit or other legal proceeding shall be instituted, except with the previous sanction of the Central Government, against any person in respect of anything done or purported to be done in exercise of the powers conferred by this Act."
def R1_s8 : T := txt!"(1) The Armed Forces (Punjab and Chandigarh) Special Powers Ordinance, 1983 (9 of 1983), is hereby repealed. (2) Notwithstanding such repeal, anything done or any action taken under the said Ordinance shall be deemed to have been done or taken under the corresponding provisions of this Act."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .state, 1⟩,
  ⟨R1_s1, 149, txt!"the Union territory of Chandigarh. (3) It shall be deemed", txt!"shall be deemed", .definition, .unionTerritory, .nobody, 1⟩,
  ⟨R1_s2, 78, txt!"means", txt!"means", .definition, .nobody, .union, 1⟩,
  ⟨R1_s2, 237, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 498, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 81, txt!"person of equivalent rank in the armed forces may", txt!"may", .power, .person, .nobody, 1⟩,
  ⟨R1_s4, 1204, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 1588, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 2019, txt!"any person who is carrying any arms, ammunition or explosive substance believed to be unlawfully held by him and may", txt!"may", .power, .person, .nobody, 1⟩,
  ⟨R1_s5, 0, txt!"Every person making a search under this Act shall have the power", txt!"shall have the power", .power, .person, .nobody, 1⟩,
  ⟨R1_s6, 165, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s7, 0, txt!"No prosecution, suit or other legal proceeding shall", txt!"No prosecution, suit or other legal proceeding shall", .prohibition, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s8, 201, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.ArmedForcesPunjabAndChandigarhSpecialPowersAct1983

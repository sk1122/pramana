import IndiaLaw.Acts.Rules.ChandigarhDisturbedAreasAct1983.RuleKinds

namespace IndiaLaw.Acts.Rules.ChandigarhDisturbedAreasAct1983
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Chandigarh Disturbed Areas Act, 1983. (2) It extends to the whole of the Union territory of Chandigarh. (3) It shall be deemed to have come into force on the 7th day of October, 1983."
def R1_s2 : T := txt!"In this Act,— (a) “Administrator” means the Administrator of the Union territory of Chandigarh appointed under article 239 of the Constitution; (b) “disturbed area” means the area which is for the time being declared by notification under section 3 to be a disturbed area."
def R1_s3 : T := txt!"The Administrator may, by notification in the Official Gazette, declare that the whole or any part of the Union territory of Chandigarh as may be specified in the notification, is a disturbed area."
def R1_s4 : T := txt!"Any Magistrate or Police Officer not below the rank of Sub-Inspector or Havildar in case of the Armed Branch of the Police may, if he is of opinion that it is necessary so to do for the maintenance of public order, after giving such due warning, as he may consider necessary, fire upon, or otherwise use force, even to the causing of death, against any person who is acting in contravention of any law or order for the time being in force in the disturbed area, prohibiting the assembly of five or more persons or the carrying of weapons or of things capable of being used as weapons or of fire-arms, ammunition or explosive substances."
def R1_s5 : T := txt!"Any Magistrate or Police Officer not below the rank of a Sub-Inspector may, if he is of opinion that it is necessary so to do, destroy any arms dump, prepared or fortified position or shelter from which armed attacks are made or are likely to be made or are attempted to be made or any structure used as training camp for armed volunteers or utilised as a hide-out by armed gangs or absconders wanted for any offence."
def R1_s6 : T := txt!"No suit, prosecution or other legal proceedings shall be instituted except with the previous sanction of the Central Governmentagainst any person in respect of anything done or purporting to be done in exercise of the powers conferred by sections 4 and 5."
def R1_s7 : T := txt!"(1) The Chandigarh Disturbed Areas Ordinance, 1983 (6 of 1983), is hereby repealed. (2) Notwithstanding such repeal, anything done or any action taken under the said Ordinance shall be deemed to have been done or taken under the corresponding provisions of this Act. STATEMENT OF OBJECTS AND REASONS The activities of the extremists, terrorists and secessionist elements in the State of Punjab and the Union territory of Chandigarh have been a matter of serious concern. These persons have been indulging in violent activities, terrorist methods and encouraging illegal activities. In order to arm the police authorities in Chandigarh with additional powers to deal with the situation which had arisen as a result of these activities and to restore conditions of peace and normalcy in Chandigarh, the President promulgated on the 7th day of October, 1983, the Chandigarh Disturbed Areas Ordinance, 1983 (No. 6 of 1983). 2. The Bill seeks to replace the Ordinance. N EW D ELНI ; P. C. SETHI. The 8th November, 1983."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .unionTerritory, 1⟩,
  ⟨R1_s1, 100, txt!"the Union territory of Chandigarh. (3) It shall be deemed", txt!"shall be deemed", .definition, .unionTerritory, .nobody, 1⟩,
  ⟨R1_s2, 23, txt!"Administrator” means", txt!"means", .definition, .administrator, .unionTerritory, 1⟩,
  ⟨R1_s2, 175, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 0, txt!"The Administrator may", txt!"may", .power, .administrator, .unionTerritory, 1⟩,
  ⟨R1_s4, 0, txt!"Any Magistrate or Police Officer not below the rank of Sub-Inspector or Havildar in case of the Armed Branch of the Police may", txt!"may", .power, .magistrate, .nobody, 1⟩,
  ⟨R1_s5, 0, txt!"Any Magistrate or Police Officer not below the rank of a Sub-Inspector may", txt!"may", .power, .magistrate, .nobody, 1⟩,
  ⟨R1_s6, 0, txt!"No suit, prosecution or other legal proceedings shall", txt!"No suit, prosecution or other legal proceedings shall", .prohibition, .nobody, .person, 1⟩,
  ⟨R1_s7, 176, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.ChandigarhDisturbedAreasAct1983

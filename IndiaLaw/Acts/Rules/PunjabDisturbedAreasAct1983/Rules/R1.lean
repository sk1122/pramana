import IndiaLaw.Acts.Rules.PunjabDisturbedAreasAct1983.RuleKinds

namespace IndiaLaw.Acts.Rules.PunjabDisturbedAreasAct1983
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called The Punjab Disturbed Areas Act, 1983. (2) It extends to the whole of the State of Punjab. (3) It shall be deemed to have come into force on the 7th day of October, 1983."
def R1_s2 : T := txt!"In this Act, “disturbed area” means an area which is for the time being declared by notification under section 3 to be a disturbed area."
def R1_s3 : T := txt!"The State Government may, by notification in the Official Gazette, declare that the whole or any part of any district of Punjab as may be specified in the notification, is a disturbed area."
def R1_s4 : T := txt!"Any Magistrate or Police Officer not below the rank of Sub-Inspector or Havildar in case of the Armed Branch of the Police may, if he is of opinion that it is necessary so to do for the maintenance of public order, after giving such due warning, as he may consider necessary, fire upon, or otherwise use force, even to the causing of death, against any person who is acting in contravention of any law or order for the time being in force in the disturbed area, prohibiting the assembly of five or more persons or the carrying of weapons or of things capable of being used as weapons or of fire-arms, ammunition or explosive substances."
def R1_s5 : T := txt!"Any Magistrate or Police Officer not below the rank of a Sub-Inspector may, if he is of the opinion that it is necessary so to do, destroy any arms dump, prepared or fortified position or shelter from which armed attacks arc made or are likely to be made or are attempted to be made or any structure used as training camp for armed volunteers or utilized as a hide-out by armed gangs or absconders wanted for any offence."
def R1_s6 : T := txt!"No suit, prosecution or other legal proceedings shall be instituted except with the previous sanction of the Central Government against any person in respect of anything done or purporting to be done in exercise of the powers conferred by sections 4 and 5."
def R1_s7 : T := txt!"(1) The Punjab Disturbed Areas Ordinance, 1983 (5 of 1983), is hereby repealed. (2) Notwithstanding such repeal, anything done or any action taken under the said Ordinance shall be deemed to have been done or taken under the corresponding provisions of this Act. STATEMENT OF OBJECTS AND REASONS The activities of the extremists, terrorists and secessionist elements in the State of Punjab and the Union territory of Chandigarh have These persons have been indulging methods and encouraging illegal police authorities in Punjab with been a matter of serious concern. in violent activities, terrorist activities. In order to arm the additional as to deal with the situation which had arisen powers a result of these activities and to restore conditions of peace and normaley in Punjab, the President promulgated on the 7th day of October, 1983. the Punjab Disturbed Areas Ordinance, 1983 (No. 5 of 1983). 2. The Bill seeks to replace the Ordinance. P. C. SETHI. N EW D EIHI ; The 8th November, 1983."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .state, 1⟩,
  ⟨R1_s1, 96, txt!"the State of Punjab. (3) It shall be deemed", txt!"shall be deemed", .definition, .state, .nobody, 1⟩,
  ⟨R1_s2, 34, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 0, txt!"The State Government may", txt!"may", .power, .governmentOfTheState, .nobody, 1⟩,
  ⟨R1_s4, 0, txt!"Any Magistrate or Police Officer not below the rank of Sub-Inspector or Havildar in case of the Armed Branch of the Police may", txt!"may", .power, .magistrate, .nobody, 1⟩,
  ⟨R1_s5, 0, txt!"Any Magistrate or Police Officer not below the rank of a Sub-Inspector may", txt!"may", .power, .magistrate, .nobody, 1⟩,
  ⟨R1_s6, 0, txt!"No suit, prosecution or other legal proceedings shall", txt!"No suit, prosecution or other legal proceedings shall", .prohibition, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s7, 172, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.PunjabDisturbedAreasAct1983

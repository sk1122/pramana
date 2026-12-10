import IndiaLaw.Acts.Rules.UttaranchalAlterationOfNameAct2006.RuleKinds

namespace IndiaLaw.Acts.Rules.UttaranchalAlterationOfNameAct2006
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Uttaranchal (Alteration of Name) Act, 2006. (2) It shall come into force on such date as the Central Government may, by notification in the Official Gazette, appoint."
def R1_s2 : T := txt!"In this Act, unless the context otherwise requires,— (a) “appointed day” means the date appointed under sub-section (2) of section 1 for the coming into force of this Act; (b) “appropriate Government” means, as respects a law relating to a matter enumerated in List I in the Seventh Schedule to the Constitution, the Central Government, and as respects any other law, the State Government; (c) “law” includes any enactment, Ordinance, regulation, order, bye-law, rule, scheme, notification or other instrument having the force of law in the whole or any part of the State of Uttaranchal."
def R1_s3 : T := txt!"As from the appointed day, the State of Uttaranchal shall be known as the State of Uttarakhand."
def R1_s4 : T := txt!"In the First Schedule to the Constitution, under the heading “I. THE STATES”, in entry 27, under the column “Name”, for the word “Uttaranchal”, the word “Uttarakhand” shall be substituted."
def R1_s5 : T := txt!"In the Fourth Schedule to the Constitution, under the heading “T ABLE ”, in entry 18, in the second column, for the word “Uttaranchal” the word “Uttarakhand” shall be substituted."
def R1_s6 : T := txt!"(1) For the purpose of giving effect to the alteration of the name of the State of Uttaranchal by section 3, the appropriate Government may, before the expiration of one year from the appointed day, by order, make such adaptations and modifications of any law made before the appointed day, whether by way of repeal or amendment, as may be necessary or expedient, and thereupon every such law shall have effect subject to the adaptations and modifications so made. (2) Nothing in sub-section (1) shall be deemed to prevent a competent Legislature or other competent authority from repealing or amending any law adapted or modified by the appropriate Government under the said sub-section."
def R1_s7 : T := txt!"Notwithstanding that no provision or insufficient provision has been made under section 6 for the adaptation of a law made before the appointed day, any court, tribunal or authority, required or empowered to enforce such law, may construe the law in such manner, without affecting the substance, as may be necessary or proper in regard to the matter before the court, tribunal or authority."
def R1_s8 : T := txt!"Where immediately before the appointed day any legal proceedings are pending to which the State of Uttaranchal is a party, the State of Uttarakhand shall be deemed to be substituted for the State of Uttaranchal in those proceedings."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s1, 82, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s2, 79, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 197, txt!"Government” means", txt!"means", .definition, .government, .centralGovernment, 1⟩,
  ⟨R1_s2, 414, txt!"includes", txt!"includes", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 27, txt!"the State of Uttaranchal shall", txt!"shall", .duty, .state, .nobody, 1⟩,
  ⟨R1_s4, 183, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 170, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s6, 125, txt!"Government may", txt!"may", .power, .government, .nobody, 1⟩,
  ⟨R1_s6, 393, txt!"shall", txt!"shall", .duty, .nobody, .legislature, 1⟩,
  ⟨R1_s6, 496, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .legislature, 1⟩,
  ⟨R1_s7, 149, txt!"any court, tribunal or authority, required or empowered to enforce such law, may", txt!"may", .power, .court, .nobody, 1⟩,
  ⟨R1_s8, 123, txt!"the State of Uttarakhand shall be deemed", txt!"shall be deemed", .definition, .state, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.UttaranchalAlterationOfNameAct2006

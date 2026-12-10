import IndiaLaw.Acts.Rules.OrissaAlterationOfNameAct2011.RuleKinds

namespace IndiaLaw.Acts.Rules.OrissaAlterationOfNameAct2011
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Orissa (Alteration of Name) Act, 2011. (2) It shall come into force on such date as the Central Government may, by notification in the Official Gazette, appoint."
def R1_s2 : T := txt!"In this Act, unless the context otherwise requires,— (a) “appointed day” means the date appointed under sub-section (2) of section 1 for the coming into force of this Act; (b) “appropriate Government” means, as respects a law relating to a matter enumerated in List I in the Seventh Schedule to the Constitution, the Central Government, and as respects any other law, the State Government; (c) “law” includes any enactment, Ordinance, regulation, order, bye-law, rule, scheme, notification or other instrument having the force of law in the whole or any part of the State of Orissa."
def R1_s3 : T := txt!"As from the appointed day, the State of Orissa shall be known as the State of Odisha."
def R1_s4 : T := txt!"In article 164 of the Constitution, in clause (1), in the proviso, for the word “Orissa”, the word “Odisha” shall be substituted."
def R1_s5 : T := txt!"In article 273, in clause (1), for the word “Orissa”, the word “Odisha” shall be substituted."
def R1_s6 : T := txt!"In the First Schedule to the Constitution, under the heading “I. THE STATES”, in entry 10, under the column “Name”, for the word “Orissa”, the word “Odisha” shall be substituted."
def R1_s7 : T := txt!"In the Fourth Schedule to the Constitution, under the heading “TABLE”, in entry 14, in the second column, for the word “Orissa”, the word “Odisha” shall be substituted."
def R1_s8 : T := txt!"(1) For the purpose of giving effect to the alteration of the name of the State of Orissa by section 3, the appropriate Government may, before the expiration of one year from the appointed day, by order, make such adaptations and modifications of any law made before the appointed day, whether by way of repeal or amendment, as may be necessary or expedient, and thereupon every such law shall have effect subject to the adaptations and modifications so made. (2) Nothing in sub-section (1) shall be deemed to prevent a competent Legislature or other competent authority from repealing or amending any law adapted or modified by the appropriate Government under the said sub-section."
def R1_s9 : T := txt!"Notwithstanding that no provision or insufficient provision has been made under section 8 for the adaptation of a law made before the appointed day, any court, tribunal or authority, required or empowered to enforce such law, may construe the law in such manner, without affecting the substance, as may be necessary or proper in regard to the matter before the court, tribunal or authority."
def R1_s10 : T := txt!"Where immediately before the appointed day any legal proceedings are pending to which the State of Orissa is a party, the State of Odisha shall be deemed to have been substituted for the State of Orissa in those proceedings. STATEMENT OF OBJECTS AND REASONS The Government of Orissa forwarded to the Central Government in December 2008, the resolution passed by the Legislative Assembly of Orissa on 28th August, 2008 that, inter alia, the name of the State specified as \"Orissa\" in the First Schedule of the Constitution be changed as \"Odisha\" and translation of the word \"Odisha\" in Hindi language should be revised as “ ओडिशा ” accordingly and authorised the Government of Orissa to place the matter before Government of India for change of name of the State and change of language of the State and change of their Hindi translations. 2. As required by the proviso to article 3 of the Constitution, the President referred the Bill to the Legislature of the State of Orissa for expressing its views thereon. The Legislative Assembly of Orissa considered the Orissa (Alteration of Name) Bill, 2009 and adopted a unanimous Resolution agreeing with the Bill. 3. The Orissa (Alteration of Name) Bill, 2010 provides for such alteration of name of the State of Orissa and contains necessary amendments to the provisions of the Constitution and also consequential provisions. P. CHIDAMBARAM. N EW D ELHI ; The 14th February, 2010."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s1, 77, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s2, 79, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 197, txt!"Government” means", txt!"means", .definition, .government, .centralGovernment, 1⟩,
  ⟨R1_s2, 414, txt!"includes", txt!"includes", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 27, txt!"the State of Orissa shall", txt!"shall", .duty, .state, .nobody, 1⟩,
  ⟨R1_s4, 116, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 80, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s6, 173, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s7, 159, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s8, 120, txt!"Government may", txt!"may", .power, .government, .nobody, 1⟩,
  ⟨R1_s8, 388, txt!"shall", txt!"shall", .duty, .nobody, .legislature, 1⟩,
  ⟨R1_s8, 491, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .legislature, 1⟩,
  ⟨R1_s9, 149, txt!"any court, tribunal or authority, required or empowered to enforce such law, may", txt!"may", .power, .court, .nobody, 1⟩,
  ⟨R1_s10, 118, txt!"the State of Odisha shall be deemed", txt!"shall be deemed", .definition, .state, .government, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.OrissaAlterationOfNameAct2011

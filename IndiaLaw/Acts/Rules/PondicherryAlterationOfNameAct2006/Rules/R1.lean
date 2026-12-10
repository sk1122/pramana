import IndiaLaw.Acts.Rules.PondicherryAlterationOfNameAct2006.RuleKinds

namespace IndiaLaw.Acts.Rules.PondicherryAlterationOfNameAct2006
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Pondicherry (Alteration of Name) Act, 2006. (2) It shall come into force on such date as the Central Government may, by notification in the Official Gazette, appoint."
def R1_s2 : T := txt!"In this Act, unless the context otherwise requires,— (a) “appointed day” means the date appointed under sub-section (2) of section 1 for the coming into force of this Act; (b) “appropriate Government” means the Central Government, and as respects a law relating to a matter enumerated in the State List or the Concurrent List in the Seventh Schedule to the Constitution in so far as any such matter is applicable in relation to the Union territory of Puducherry, also the administrator of the Union territory of Puducherry; (c) “law” includes any enactment, Ordinance, regulation, order, bye-law, rule, scheme, notification or other instrument having the force of law in the whole or any part of the Union territory of Pondicherry."
def R1_s3 : T := txt!"As from the appointed day, the Union territory of Pondicherry shall be known as the Union territory of Puducherry."
def R1_s4 : T := txt!"In Part VIII of the Constitution, for the word “Pondicherry”, wherever it occurs, the word “Puducherry” shall be substituted."
def R1_s5 : T := txt!"In the First Schedule to the Constitution, under the heading “II. THE UNION TERRITORIES”, in entry 6, under the column “Name”, for the word “Pondicherry”, the word “Puducherry” shall be substituted."
def R1_s6 : T := txt!"In the Fourth Schedule to the Constitution, under the heading “TABLE”, in entry 30, in the second column, for the word “Pondicherry” the word “Puducherry” shall be substituted."
def R1_s7 : T := txt!"In the Government of Union Territories Act, 1963, in section 2, in sub-section (1), in clause (h), for the word “Pondicherry”, the word “Puducherry” shall be substituted."
def R1_s8 : T := txt!"(1) For the purpose of giving effect to the alteration of the name of the Union territory of Pondicherry by section 3, the appropriate Government may, before the expiration of one year from the appointed day, by order, make such adaptations and modifications of any law made before the appointed day, whether by way of repeal or amendment, as may be necessary or expedient, and thereupon every such law shall have effect subject to the adaptations and modifications so made. (2) Nothing in sub-section (1) shall be deemed to prevent Parliament or Legislative Assembly of the Union territory of Puducherry or other competent authority from repealing or amending any law adapted or modified by the appropriate Government under the said sub-section."
def R1_s9 : T := txt!"Notwithstanding that no provision or insufficient provision has been made under section 8 for the adaptation of a law made before the appointed day, any court, tribunal or authority, required or empowered to enforce such law, may construe the law in such manner, without 1. 1st October, 2006, vide notification No. S.O. 1627(E), dated, 28th September, 2006, see Gazette of India, Extraordinary, Part II, sec. 3(ii). affecting the substance, as may be necessary or proper in regard to the matter before the court, tribunal or authority."
def R1_s10 : T := txt!"Where immediately before the appointed day any legal proceedings are pending to which the administrator of the Union territory of Pondicherry is a party, or the Union of India represented by the said administrator is a party, then, for the purposes of those proceedings, any reference to the administrator of the Union territory of Pondicherry shall be construed as a reference to the administrator of the Union territory of Puducherry. _____ STATEMENT OF OBJECTS AND REASONS The people of Pondicherry have been demanding since long renaming of the Union territory of Pondicherry as the Union territory of Puducherry on the basis that in the ancient time the said territory was known as Puducherry. The Legislative Assembly of Pondicherry passed an official resolution on the 15th October, 1980 requesting the Government of India to pass necessary legislation for altering the name of Pondicherry. The proposal was also approved by the then Council of Ministers of the Union territory of Pondicherry. Subsequently, in 1996, the Council of Ministers reiterated their request for changing the name of Pondicherry as Puducherry and forwarded the proposal to the Government of India for approval. Further, in 1999, the Chief Minister of Pondicherry again reiterated the proposal for change of name of the Union territory of Pondicherry. 2. Therefore, it has been decided to introduce a Bill for the purpose of altering the name of the Union territory of Pondicherry to Union territory of Puducherry by amending, inter alia, the -- (a) Part VIII of the Constitution; (b) First Schedule of the Constitution; (c) Fourth Schedule of the Constitution; and (d) The Government of Union Territories Act, 1963. 3. The Bill seeks to achieve the above object. SHIVRAJ V. PATIL."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s1, 82, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s2, 79, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 197, txt!"Government” means", txt!"means", .definition, .government, .centralGovernment, 1⟩,
  ⟨R1_s2, 548, txt!"includes", txt!"includes", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 27, txt!"the Union territory of Pondicherry shall", txt!"shall", .duty, .unionTerritory, .nobody, 1⟩,
  ⟨R1_s4, 112, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 193, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s6, 167, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s7, 21, txt!"Union Territories Act, 1963, in section 2, in sub-section (1), in clause (h), for the word “Pondicherry”, the word “Puducherry” shall", txt!"shall", .duty, .union, .nobody, 1⟩,
  ⟨R1_s8, 135, txt!"Government may", txt!"may", .power, .government, .nobody, 1⟩,
  ⟨R1_s8, 403, txt!"shall", txt!"shall", .duty, .nobody, .parliament, 1⟩,
  ⟨R1_s8, 506, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .parliament, 1⟩,
  ⟨R1_s9, 149, txt!"any court, tribunal or authority, required or empowered to enforce such law, may", txt!"may", .power, .court, .nobody, 1⟩,
  ⟨R1_s10, 309, txt!"the Union territory of Pondicherry shall be construed", txt!"shall be construed", .definition, .unionTerritory, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.PondicherryAlterationOfNameAct2006

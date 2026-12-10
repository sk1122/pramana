import IndiaLaw.Acts.Rules.MarkingOfHeavyPackagesAct1951.RuleKinds

namespace IndiaLaw.Acts.Rules.MarkingOfHeavyPackagesAct1951
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Marking of Heavy Packages Act, 1951. (2) It extends to the whole of India. (3) It shall come into force on such date as the Central Government may, by notification in the Official Gazette, appoint."
def R1_s2 : T := txt!"In this Act, unless the context otherwise requires,— (a) “heavy package” means a package or other object weighing not less that one metric ton, which is equal to one thousand kilogrammes or 2204.6 standard pounds or 26.8 standard maunds; (b) “inland water-way” means any canal, river, lake or other navigable water in India."
def R1_s3 : T := txt!"Every person consigning a heavy package for transport by sea or inland water-way from any place in India shall have marked thereon plainly, durably and conspicuously the gross weight of the packages: Provided that in cases or circumstances specified by rules made under this Act where it is difficult to determine the correct weight, only the approximate weight may be so marked."
def R1_s4 : T := txt!"(1) The Central Government may, by notification in the Official Gazette, appoint such persons as it thinks fit to be inspectors for the purposes of this Act and assign to each of them one or more areas to be specified in the notification, or to two or more of them the same area to be so specified. (2) Every inspector shall be deemed to be a public servant within the meaning of section 21 of the Indian Penal Code (45 of 1860)."
def R1_s5 : T := txt!"Subject to any rules made by the Central Government in this behalf, an inspector appointed under sub-section (1) of section 4 may— (a) enter, with such assistants as he considers necessary, and inspect any place or vessel and examine any packages found therein; (b) if, on such examination, any heavy package is found not to have been marked in accordance with the provisions of section 3, direct that the package shall not be transported by sea or inland waterway until it has been marked in accordance with those provisions: Provided that, instead of issuing any direction as aforesaid, the inspector may himself cause the package to be marked in accordance with the provisions of section 3; and in any such case, the expenses incurred by him for such marking shall be recoverable as an arrear of land revenue from the person consigning the package for transport."
def R1_s6 : T := txt!"(1) If any person contravenes— (a) the provisions of section 3, or (b) any direction given by an inspector under clause (b) of section 5, he shall be punishable with fine which may extend to five hundred rupees. (2) If any person wilfully obstructs an inspector in the exercise of his powers under this Act, he shall be punishable with fine which may extend to two hundred rupees."
def R1_s7 : T := txt!"(1) Where the person committing an offence under this Act is a company, the company as well as every person in charge of, and responsible to, the company for the conduct of its business at the time of the commission of the offence shall be deemed to be guilty of the offence and shall be liable to be proceeded against and punished accordingly: Provided that nothing contained in this sub-section shall render any such person liable to any punishment if he proves that the offence was committed without his knowledge or that he exercised all due diligence to prevent the commission of such offence. (2) Notwithstanding anything contained in sub-section (1), where an offence under this Act has been committed by a company and it is proved that the offence has been committed with the consent or connivance of, or that the commission of the offence is attributable to any neglect on the part of, any director, manager, secretary or other officer of the company, such director, manager, secretary or other officer shall also be deemed to be guilty of that offence and shall be liable to be proceeded against and punished accordingly. Explanation.—For the purposes of this section,— (a) “company” means any body corporate and includes a firm or other association of individuals, and (b) “director”, in relation to a firm, means a partner in the firm."
def R1_s8 : T := txt!"(1) No court inferior to that of a Presidency Magistrate or a Magistrate of the first class shall try any offence under this Act. (2) No court shall take cognizance of any offence under this Act except on a complaint in writing made by an inspector within six months of the date on which the offence is alleged to have been committed."
def R1_s9 : T := txt!"No suit, prosecution or other legal proceeding shall lie against any person for anything which is in good faith done or intended to be done under this Act."
def R1_s10 : T := txt!"(1) The Central Government may, by notification in the Official Gazette, make rules providing for— (a) the conditions as to the manner of marking of heavy packages, the manner of their packing and the type of covering to be used; (b) the cases or circumstances in which the approximate weight of heavy packages instead of their correct weight may be marked; (c) any other matter which has to be, or may be, provided for by rules. (2) Every rule made under this section shall be laid as soon as may be after it is made before each House of Parliament while it is in session for a total period of thirty days which may be comprised in one session or in two successive sessions, and if, before the expiry of the session in which it is so laid or the session immediately following, both Houses agree in making any modification in the rule or both Houses agree that the rule should not be made, the rule shall thereafter have effect only in such modified form or be of no effect, as the case may be; so, however, that any such modification or annulment shall be without prejudice to the validity of anything previously done under that rule. _________ STATEMENT OF OBJECTION AND REASONS The Government concerning the Marking of the Weight of Heavy transported by Vessels adopted by the International Labour Conference in 1929 has been ratified by India. The Convention requires that any package or object of one thousand kilogrammes (one metric ton) or more gross weight consigned within the territory of any Member country for transport by sea or inland water-way should have its gross weight plainly and durably marked upon it on the outside before it is loaded on a ship or vessel. This will prevent heavy unmarked packaged from being lifted by mechanical means which are intended for smaller loads. The purposes of the Bill is to give effect to the Convention in India. N EW D ELHI : SRI PRAKASA. The 17th June, 1950."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s1, 113, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s2, 79, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 271, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 0, txt!"Every person consigning a heavy package for transport by sea or inland water-way from any place in India shall", txt!"shall", .duty, .person, .nobody, 1⟩,
  ⟨R1_s3, 362, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 4, txt!"The Central Government may", txt!"may", .power, .centralGovernment, .person, 1⟩,
  ⟨R1_s4, 319, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 29, txt!"the Central Government in this behalf, an inspector appointed under sub-section (1) of section 4 may", txt!"may", .power, .centralGovernment, .nobody, 1⟩,
  ⟨R1_s5, 416, txt!"shall not", txt!"shall not", .prohibition, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 605, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 764, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s6, 143, txt!"shall be punishable", txt!"shall be punishable", .penalty, .nobody, .person, 1⟩,
  ⟨R1_s6, 221, txt!"any person wilfully obstructs an inspector in the exercise of his powers under this Act, he shall be punishable", txt!"shall be punishable", .penalty, .person, .nobody, 1⟩,
  ⟨R1_s7, 231, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s7, 279, txt!"shall be liable to", txt!"shall be liable to", .penalty, .nobody, .nobody, 1⟩,
  ⟨R1_s7, 397, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s7, 1012, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s7, 1066, txt!"shall be liable to", txt!"shall be liable to", .penalty, .nobody, .nobody, 1⟩,
  ⟨R1_s7, 1202, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s8, 4, txt!"No court inferior to that of a Presidency Magistrate or a Magistrate of the first class shall", txt!"No court inferior to that of a Presidency Magistrate or a Magistrate of the first class shall", .prohibition, .court, .nobody, 1⟩,
  ⟨R1_s8, 134, txt!"No court shall", txt!"No court shall", .prohibition, .court, .nobody, 1⟩,
  ⟨R1_s9, 0, txt!"No suit, prosecution or other legal proceeding shall", txt!"No suit, prosecution or other legal proceeding shall", .prohibition, .nobody, .person, 1⟩,
  ⟨R1_s10, 4, txt!"The Central Government may", txt!"may", .power, .centralGovernment, .nobody, 1⟩,
  ⟨R1_s10, 345, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s10, 401, txt!"may", txt!"may", .power, .nobody, .parliament, 1⟩,
  ⟨R1_s10, 471, txt!"shall", txt!"shall", .duty, .nobody, .parliament, 1⟩,
  ⟨R1_s10, 901, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s10, 1050, txt!"shall", txt!"shall", .duty, .nobody, .government, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.MarkingOfHeavyPackagesAct1951

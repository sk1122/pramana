import IndiaLaw.Acts.Rules.EastPunjabUrbanRentRestrictionActExtensionToChandigarhAct1974.RuleKinds

namespace IndiaLaw.Acts.Rules.EastPunjabUrbanRentRestrictionActExtensionToChandigarhAct1974
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the East Punjab Urban Rent Restriction Act (Extension to Chandigarh) Act, 1974."
def R1_s2 : T := txt!"In this Act, “the Act” means the East Punjab Urban Rent Restriction Act, 1949 (East Punjab Act III of 1949) as it extended to, and was in force in, certain areas in the pre-reorganisation State of Punjab (being areas which were administered by municipal committees, cantonment boards, town committees or notified area committees or areas notified as urban areas for the purposes of that Act) immediately before the 1st day of November, 1966."
def R1_s3 : T := txt!"Notwithstanding anything contained in any judgment, decree or order of any court, the Act shall, subject to the modifications specified in the Schedule, be in force in, and be deemed to have been in force with effect from the 4th day of November, 1972 in, the Union territory of Chandigarh as if the provisions of the Act as so modified had been included in and formed part of this section and as if this section had been in force at all material times."
def R1_s4 : T := txt!"(1) Notwithstanding anything contained in any judgment, decree or order of any court, anything done or any action taken (including any notification or direction issued or rents fixed or permission granted or order made) or purported to have been done or taken under the Act shall be deemed to be as valid and effective as if the provisions of this Act had been in force at all material times when such thing was done or such action was taken. (2) Nothing in this Act shall render any person guilty of any offence for any contravention of the provisions of the Act which occurred before the commencement of this Act. THE SCHEDULE (See section 3) M ODIFICATIONS IN THE A CT"
def R1_s7 : T := txt!"(i) after clause (d), insert — „(dd) “notification” means a notification published in the Official Gazette;‟; (ii) for clause (j), substitute — „(j) “urban area” means the area comprised in Chandigarh as defined in clause (d) of section 2 of the Capital of Punjab (Development and Regulation) Act, 1952 (Punjab Act XXVII of 1952) and includes such other area comprised in the Union territory of Chandigarh as the Central Government may, having regard to the density of the population and the nature and extent of the accommodation available therein and other relevant factors, declare by notification to be urban for the purposes of this Act.‟."
def R1_s8 : T := txt!"“20. Power to make rules. — (1) The Central Government may, by notification, make rules for the purpose of carrying out all or any of the provisions of this Act. (2) Every rule made under this section shall be laid, as soon as may be after it is made, before each House of Parliament, while it is in session, for a total period of thirty days which may be comprised in one session or in two or more successive sessions, and if, before the expiry of the session immediately following the session or the successive sessions aforesaid, both Houses agree in making any modification in the rule or both Houses agree that the rule should not be made, the rule shall thereafter have effect only in such modified form or be of no effect, as the case may be; so, however, that any such modification or annulment shall be without prejudice to the validity of anything previously done under that rule.”."

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 27, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 71, txt!"any court, the Act shall", txt!"shall", .duty, .court, .nobody, 1⟩,
  ⟨R1_s4, 274, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 447, txt!"Nothing in this Act shall", txt!"Nothing in this Act shall", .saving, .nobody, .person, 1⟩,
  ⟨R1_s7, 60, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s7, 180, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s8, 36, txt!"The Central Government may", txt!"may", .power, .centralGovernment, .nobody, 1⟩,
  ⟨R1_s8, 205, txt!"shall", txt!"shall", .duty, .nobody, .parliament, 1⟩,
  ⟨R1_s8, 658, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s8, 807, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.EastPunjabUrbanRentRestrictionActExtensionToChandigarhAct1974

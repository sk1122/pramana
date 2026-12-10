import IndiaLaw.Acts.Rules.LushaiHillsDistrictChangeOfNameAct1954.RuleKinds

namespace IndiaLaw.Acts.Rules.LushaiHillsDistrictChangeOfNameAct1954
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Lushai Hills District (Change of Name) Act, 1954. (2) It shall come into force on such date as the Central Government may, by notification in the Official Gazette, appoint."
def R1_s2 : T := txt!"The tribal area in Assam now known as the Lushai Hills District shall, as from the commencement of this Act, be known as the Mizo District."
def R1_s3 : T := txt!"In the Sixth Schedule to the Constitution, in paragraph 20,— (a) after sub-paragraph (2), the following sub-paragraph shall be inserted namely:— “(2A) The Mizo District shall comprise the area which at the commencement of this Constitution was known as the Lushai Hills District.”; (b) in sub-paragraph (3), after the words “United Khasi-Jaintia Hills District” the words “and the Mizo District” shall be inserted; and (c) in Part A of the table, for the words “The Lushai Hills District”, the words “The Mizo District” shall be substituted."
def R1_s4 : T := txt!"Any reference to the Lushai Hills District in any law, instrument or other document shall, unless the context otherwise requires, be construed as a reference to the Mizo District. 1. 1st September, 1954, vide notifn. No. S.R.O. 2832 (E), dated 1st September, 1954, see Gazette of India, Extraordinary, Part II, sec. 3(i). STATEMENT OF OBJECTS AND REASONS The Lushai Hills District is one of the six autonomous districts in the tribal areas of Assam specified in Part A of the table appended to paragraph 20 of the Sixth Schedule to the Constitution. The district is largely inhabited by tribes who are collectively known as “Mizos-Lusei” being one of these tribes. There has, therefore, been a demand that the district should be renamed “Mizo District”; the ‘Hills’ will continue to be called ‘Lushai Hills’. The present Bill is intended to achieve this purpose. N EW D ELHI ; K.N. KATJU. The 16th January, 1954."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s1, 88, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s2, 64, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 120, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 175, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 412, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 544, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 84, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.LushaiHillsDistrictChangeOfNameAct1954

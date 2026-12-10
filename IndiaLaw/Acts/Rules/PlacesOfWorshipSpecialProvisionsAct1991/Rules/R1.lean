import IndiaLaw.Acts.Rules.PlacesOfWorshipSpecialProvisionsAct1991.RuleKinds

namespace IndiaLaw.Acts.Rules.PlacesOfWorshipSpecialProvisionsAct1991
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Places of Worship (Special Provisions) Act, 1991. (2) It extends to the whole of India except the State of Jammu and Kashmir*. (3) The provisions of sections 3, 6 and 8 shall come into force at once and the remaining provisions of this Act shall be deemed to have come into force on the 11th day of July, 1991."
def R1_s2 : T := txt!"In this Act, unless the context otherwise requires,— (a) “commencement of this Act” means the commencement of this Act on the 11th day of July, 1991; (b) “conversion”, with its grammatical variations, includes alteration or change of whatever nature; (c) “place of worship” means a temple, mosque, gurudwara, church, monastery or any other place of public religious worship of any religious denomination or any section thereof, by whatever name called."
def R1_s3 : T := txt!"No person shall convert any place of worship of any religious denomination or any section thereof into a place of worship of a different section of the same religious denomination or of a different religious denomination or any section thereof."
def R1_s4 : T := txt!"(1) It is hereby declared that the religious character of a place of worship existing on the 15th day of August, 1947 shall continue to be the same as it existed on that day. (2) If, on the commencement of this Act, any suit, appeal or other proceeding with respect to the conversion of the religious character of any place of worship, existing on the 15th day of August, 1947, is pending before any court, tribunal or other authority, the same shall abate, and no suit, appeal or other proceeding with respect to any such matter shall lie on or after such commencement in any court, tribunal or other authority: Provided that if any suit, appeal or other proceeding, instituted or filed on the ground that conversion has taken place in the religious character of any such place after the 15th day of August, 1947, is pending on the commencement of this Act, such suit, appeal or other proceeding shall not so abate and every such suit, appeal or other proceeding shall be disposed of in accordance with the provisions of sub-section (1). (3) Nothing contained in sub-section (1) and sub-section (2) shall apply to,— (a) any place of worship referred to in the said sub-sections which is an ancient and historical monument or an archaeological site or remains covered by the Ancient Monuments and Archaeological Sites and Remains Act, 1958 (24 of 1958) or any other law for the time being in force; (b) any suit, appeal or other proceeding, with respect to any matter referred to in sub-section (2), finally decided, settled or disposed of by a court, tribunal or other authority before the commencement of this Act; (c) any dispute with respect to any such matter settled by the parties amongst themselves before such commencement; (d) any conversion of any such place effected before such commencement by acquiescence; (e) any conversion of any such place effected before such commencement which is not liable to be challenged in any court, tribunal or other authority being barred by limitation under any law for the time being in force."
def R1_s5 : T := txt!"Nothing contained in this Act shall apply to the place or place of worship commonly known as Ram Janma Bhumi-Babri Masjid situated in Ayodhya in the State of Uttar Pradesh and to any suit, appeal or other proceeding relating to the said place or place of worship."
def R1_s6 : T := txt!"(1) Whoever contravenes the provisions of section 3 shall be punishable with imprisonment for a term which may extend to three years and shall also be liable to fine. (2) Whoever attempts to commit any offence punishable under sub-section (1) or to cause such offence to be committed and in such attempt does any act towards the commission of the offence shall be punishable with the punishment provided for the offence. (3) Whoever abets, or is a party to a criminal conspiracy to commit, an offence punishable under sub-section (1) shall, whether such offence be or be not committed in consequence of such abetment or in pursuance of such criminal conspiracy, and notwithstanding anything contained in section 116 of the Indian Penal Code (45 of 1860), be punishable with the punishment provided for the offence."
def R1_s7 : T := txt!"The provisions of this Act shall have effect notwithstanding anything inconsistent therewith contained in any other law for the time being in force or any instrument having effect by virtue of any law other than this Act."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .state, 1⟩,
  ⟨R1_s1, 125, txt!"the State of Jammu and Kashmir*. (3) The provisions of sections 3, 6 and 8 shall", txt!"shall", .duty, .state, .nobody, 1⟩,
  ⟨R1_s1, 271, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 90, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 288, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 0, txt!"No person shall", txt!"No person shall", .prohibition, .person, .nobody, 1⟩,
  ⟨R1_s4, 118, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 396, txt!"any court, tribunal or other authority, the same shall", txt!"shall", .duty, .court, .nobody, 1⟩,
  ⟨R1_s4, 530, txt!"shall", txt!"shall", .duty, .nobody, .court, 1⟩,
  ⟨R1_s4, 897, txt!"shall not", txt!"shall not", .prohibition, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 964, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 1100, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 30, txt!"shall", txt!"shall", .duty, .nobody, .state, 1⟩,
  ⟨R1_s6, 4, txt!"Whoever contravenes the provisions of section 3 shall be punishable", txt!"shall be punishable", .penalty, .whoever, .nobody, 1⟩,
  ⟨R1_s6, 137, txt!"shall also be liable to fine", txt!"shall also be liable to fine", .penalty, .nobody, .whoever, 1⟩,
  ⟨R1_s6, 355, txt!"shall be punishable", txt!"shall be punishable", .penalty, .nobody, .whoever, 1⟩,
  ⟨R1_s6, 534, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s7, 27, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.PlacesOfWorshipSpecialProvisionsAct1991

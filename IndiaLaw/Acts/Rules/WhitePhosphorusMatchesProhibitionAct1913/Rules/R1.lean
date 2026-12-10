import IndiaLaw.Acts.Rules.WhitePhosphorusMatchesProhibitionAct1913.RuleKinds

namespace IndiaLaw.Acts.Rules.WhitePhosphorusMatchesProhibitionAct1913
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the White Phosphorus Matches Prohibition Act, 1913. (2) It extends to the whole of India except the territories which, immediately before the 1st November, 1956, were comprised in Part B States; and (3) It shall come into force on the first day of July, 1913, with the exception of section 6, which shall come into force on the first day of July, 1914."
def R1_s2 : T := txt!"In this Act, “white phosphorus” means the substance commonly known as white or yellow phosphorus."
def R1_s4 : T := txt!"(1) No person shall use white phosphorus in the manufacture of matches. (2) Any person who uses, or permits the use by any person under his control of, white phosphorus in the manufacture of matches, shall be punishable with fine which may extend to two hundred rupees."
def R1_s5 : T := txt!"(1) Every person who manufactures matches shall allow an Inspector of Factories appointed under the Indian Factories Act, 1911 (12 of 1911), at any time to take for analysis sufficient samples of any material in use or mixed for use, in such manufacture: Provided that any such person may, at the time the sample is taken, and on providing the necessary appliances, require the Inspector to divide the sample so taken into two parts, and to mark, seal and deliver to him one part. (2) Any person who refuses to permit any such Inspector of Factories as aforesaid to take a sample, in accordance with the provisions of sub-section (1), shall be punishable with fine which may extend to two hundred rupees."
def R1_s6 : T := txt!"(1) No person shall sell, or offer or expose for sale, or have in his possession for the purposes of sale, any matches made with white phosphorus. (2) Any person who contravenes the provisions of sub-section (1) may, on complaint to a Presidency Magistrate, Sub-divisional Magistrate or Magistrate of the first class, be ordered to forfeit any such matches in his possession, and any matches so forfeited shall be destroyed or otherwise dealt with as the Magistrate may direct. ________"

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s1, 233, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s1, 326, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 36, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 4, txt!"No person shall", txt!"No person shall", .prohibition, .person, .nobody, 1⟩,
  ⟨R1_s4, 119, txt!"any person under his control of, white phosphorus in the manufacture of matches, shall be punishable", txt!"shall be punishable", .penalty, .person, .nobody, 1⟩,
  ⟨R1_s5, 4, txt!"Every person who manufactures matches shall", txt!"shall", .duty, .person, .nobody, 1⟩,
  ⟨R1_s5, 635, txt!"shall be punishable", txt!"shall be punishable", .penalty, .person, .nobody, 1⟩,
  ⟨R1_s6, 4, txt!"No person shall", txt!"No person shall", .prohibition, .person, .nobody, 1⟩,
  ⟨R1_s6, 151, txt!"Any person who contravenes the provisions of sub-section (1) may", txt!"may", .power, .person, .magistrate, 1⟩,
  ⟨R1_s6, 405, txt!"shall", txt!"shall", .duty, .nobody, .magistrate, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.WhitePhosphorusMatchesProhibitionAct1913

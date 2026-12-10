import IndiaLaw.Acts.Rules.ReciprocityAct1943.RuleKinds

namespace IndiaLaw.Acts.Rules.ReciprocityAct1943
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Reciprocity Act, 1943. (2) it extends to the whole of India ***. (3) It shall come into force on the 1st day of September, 1943."
def R1_s2 : T := txt!"In this Act, unless there is anything repugnant in the subject or context— 5 6 (a) “British Possession” means any part of His Majesty's dominions *** and includes a protectorate or other territory administered by a British Possession as a mandatory on behalf of the League of Nations; and where parts of those dominions are under both a central and a local legislature, the expression shall mean either each part under a local legislature or all parts under the central legislature; 7 7 (b) “entry” includes landing at any port in India during the stay in India of a ship or aircraft on its way to a destination outside India : * * * * *"
def R1_s4 : T := txt!"Where by the law or practice of any British Possession persons of Indian origin are subject in that British Possession to disabilities in respect of entry into, or travel, residence, the acquisition, holding or disposal of property, the enjoyment of educational facilities, the holding of public office, the carrying on of any occupation, trade, business or profession, or the exercise of the franchise in, that British Possession, to which in respect of the like matters in India persons domiciled in that British British Possession are not subject in India, the Central Government may, by notification in the Official Gazette, direct that the same disabilities or disabilities as similar thereto as may be shall, notwithstanding anything contained in any other law for the time being in force, be imposed in India on persons not being of Indian origin who- are domiciled in that British Possession."
def R1_s5 : T := txt!"If any person alleged to be domiciled in any British Possession and to be subject to the provisions of this Act pleads that he is not so domiciled, or that the provisions of this Act do not apply to him, the onus of proving the truth of such a plea shall be on him."
def R1_s6 : T := txt!"Any direction made by the Central Government under section 3 imposing disabilities in respect of entry into or travel or residence in India upon persons domiciled in a British Possession shall not, until the expiry of six months after the termination of the present hostilities, apply to any person domiciled in that British Possession who is a member of its armed forces."
def R1_s7 : T := txt!"(1) The Central Government may, by notification in the Official Gazette, make rules for carrying out the purposes of this Act. (2) In particular and without prejudice to the generality of the foregoing power, rules made under this section may provide — (a) for the setting up of machinery to ascertain the disabilities in respect of any of the matters specified in section 3 to which persons of Indian origin are subject in any British Possession; (b) for the establishment of a suitable agency to administer the rules and for defining its functions and powers; (c) for specifying the disabilities that shall, when a direction has been made under section 3, be imposed in India on persons not being of Indian origin who are domiciled in any British Possession and for the imposition on them of the disabilities so specified; (d) for the enforcement, by the prescription of a penalty by way of imprisonment or fine or both, or any rule made under clause (c); (e) for authorizing the arrest of any person contravening or reasonably suspected of contravening any rule made under clause (c), and for prescribing the duties of public servants and others in regard to such arrests. (3) Every rule made under this Act shall be laid, as soon as may be after it is made, before each House of Parliament, while it is in session, for a total period of thirty days which may be comprised in one session or in two or more successive sessions, and if, before the expiry of the session immediately following the session or the successive sessions aforesaid, both Houses agree in making any modification in the rule or both Houses agree that the rule should not be made the rule shall thereafter have effect only in such modified form or be of no effect, as the case may be; so, however, that any such modification or annulment shall be without prejudice to the validity of anything previously done under that rule."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s1, 103, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 110, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 391, txt!"shall mean", txt!"shall mean", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 509, txt!"includes", txt!"includes", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 560, txt!"the Central Government may", txt!"may", .power, .centralGovernment, .nobody, 1⟩,
  ⟨R1_s4, 708, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s5, 249, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s6, 145, txt!"persons domiciled in a British Possession shall not", txt!"shall not", .prohibition, .person, .nobody, 1⟩,
  ⟨R1_s7, 4, txt!"The Central Government may", txt!"may", .power, .centralGovernment, .nobody, 1⟩,
  ⟨R1_s7, 239, txt!"may", txt!"may", .power, .nobody, .person, 1⟩,
  ⟨R1_s7, 605, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s7, 1213, txt!"shall", txt!"shall", .duty, .nobody, .parliament, 1⟩,
  ⟨R1_s7, 1665, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s7, 1814, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.ReciprocityAct1943

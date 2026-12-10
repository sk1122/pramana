import IndiaLaw.Acts.Rules.VoluntarySurrenderOfSalariesExemptionFromTaxationAct1961.RuleKinds

namespace IndiaLaw.Acts.Rules.VoluntarySurrenderOfSalariesExemptionFromTaxationAct1961
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the Voluntary Surrender of Salaries (Exemption from Taxation) Act, 1961."
def R1_s2 : T := txt!"Notwithstanding anything contained in the Indian Income-tax Act, 1922 (11 of 1922), or in any other law for the time being in force relating to taxation on income, no income-tax or super-tax shall be payable by any person— (a) where his salary is paid out of the Consolidated Fund of India or of the Consolidated Fund of a State, in respect of that part of the salary due to him for any period after the 31st day of March, 1961 which he has, by a declaration in writing, volunteered to forego in the public interest; (b) in any other case, in respect of that part of the salary which is due to him for any period after the 31st day of March, 1961 which has been, in the public interest, surrendered in favour of, and paid to, the Central Government in accordance with the rules made in this behalf by that Government; and such part of the salary shall not be included in his total income for the purposes of any law relating to taxation on income."
def R1_s3 : T := txt!"The provision of section 2 shall apply in relation to any allowances due to any such person as is referred to therein for any period after the 31st day of March, 1961 as they apply in relation to his salary."
def R1_s4 : T := txt!"(1) The Central Government may, by notification in the Official Gazette, make rules to carry out the purposes of this Act. (2) Every rule made under this section shall be laid as soon as may be after it is made before each House of Parliament while it is in session for a total period of thirty days which may be comprised in one session or in two or more successive sessions, and if, before the expiry of the session immediately following the session or the successive sessions aforesaid both Houses agree in making any modification in the rule or both Houses agree that the rule should not be made, the rule shall thereafter have effect only in such modified from or be of no effect, as the case may be; so however that any such modification or annulment shall be without prejudice to the validity of anything previously done under that rule."
def R1_s5 : T := txt!"(1) The Voluntary Surrender of Salaries (Exemption from Taxation) Act, 1950 (61 of 1950), is hereby repealed. (2) Notwithstanding such repeal any declaration made under the said Act shall be deemed to be a declaration made for the purposes of this Act. STATEMENT OF OBJECTS AND REASONS Under the Voluntary Surrender of Salaries (Exemption from Taxation) Act, 1950 a person whose salary is either specified in the Second Schedule to the Constitution or is determined by any Central, State or Provincial Act, is exempted from taxation on income in respect of such part of his salary and allowances as is foregone by him in the public interest by a declaration in writing. The object of the present Bill is to extend the scope of this exemption to all salaried employees, whether in Government or private employment in respect of salaries and allowances due for any period after the 31st March, 1961. N EW D ELHI ; MORARJI R. DESAI. The 5th August, 1961."

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 191, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s2, 848, txt!"shall not", txt!"shall not", .prohibition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 27, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s4, 4, txt!"The Central Government may", txt!"may", .power, .centralGovernment, .nobody, 1⟩,
  ⟨R1_s4, 162, txt!"shall", txt!"shall", .duty, .nobody, .parliament, 1⟩,
  ⟨R1_s4, 610, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 757, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 182, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.VoluntarySurrenderOfSalariesExemptionFromTaxationAct1961

import IndiaLaw.Acts.Rules.AnandMarriageAct1909.RuleKinds

namespace IndiaLaw.Acts.Rules.AnandMarriageAct1909
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Anand Marriage Act, 1909; and. (2) Its extends to the whole of India ***."
def R1_s2 : T := txt!"All marriages which may be or may have been duly solemnized according to the Sikh marriage ceremony called Anand (commonly known as Anand Karaj) shall be, and shall be deemed to have been with effect from the date Of the solemnization or each respectively, good and valid in law."
def R1_s3 : T := txt!"Nothing in this Act shall apply to— (a) any marriage between persons not professing the Sikh religion, or (b) any marriage which has been judically declared to be null and void."
def R1_s4 : T := txt!"Nothing in this Act shall affect the validity of any marriage duly solemnized according to any other marriage ceremony customary among the Sikhs."
def R1_s5 : T := txt!"Nothing in this Act shall be deemed to validate any marriage between persons who are related to each other in any degree of consanguinity or effinity which would, according to the customary law of the Sikhs, render a marriage between them illegal."
def R1_s6 : T := txt!"(1) For the purposes of facilitation of proof of marriage ceremony (commonly known as Anand Karaj) customary among the Sikhs, the State Government shall, without prejudice to anything contained in the Hindu Marriage Act, 1955 (25 of 1955) or any other law for the time being in force, make rules providing that the parties to any such marriage whether solemnized before or after the commencement of the Anand Marriage (Amendment) Act, 2012, may have the particulars relating to their marriage entered, in such manner and subject to such conditions as may be provided in the said rules, in a Marriage Register kept by such officer of the State Government or of a local authority authorised by the State Government, by notification in the Official Gazette, in this behalf. (2) The Marriage Register shall, at all reasonable times, be open for inspection, and shall be admissible as evidence of the statements contained therein and certified extracts therefrom shall, on an application, be given by the Registrar to the parties to the marriage on payment of such fees as may be provided in the rules. (3) Notwithstanding anything contained in this section, the validity of any Anand Marriage solemnized shall in no way be affected by the omission to make an entry in the Marriage Register. (4) Every rule made by the State Government under this section shall be laid before the State Legislature, as soon as may be, after they are made. 1. The Act has extended to Dadra and Nagar Haveli by Reg. 6 of 1963, s. 2 and first Schedu le (w.e.f. 1-7-1965). (w.e.f. 31-10- 2019). (5) The parties to the marriage, whose marriage has been registered under this Act, shall not be required to get their marriage registered under any other law for the time being in force (including State Act). __________"

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 145, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 159, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 0, txt!"Nothing in this Act shall", txt!"Nothing in this Act shall", .saving, .nobody, .person, 1⟩,
  ⟨R1_s4, 0, txt!"Nothing in this Act shall", txt!"Nothing in this Act shall", .saving, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 0, txt!"Nothing in this Act shall", txt!"Nothing in this Act shall", .saving, .nobody, .person, 1⟩,
  ⟨R1_s6, 126, txt!"the State Government shall", txt!"shall", .duty, .governmentOfTheState, .nobody, 1⟩,
  ⟨R1_s6, 441, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s6, 692, txt!"the State Government, by notification in the Official Gazette, in this behalf. (2) The Marriage Register shall", txt!"shall", .duty, .governmentOfTheState, .nobody, 1⟩,
  ⟨R1_s6, 857, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s6, 958, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s6, 1200, txt!"shall", txt!"shall", .duty, .nobody, .governmentOfTheState, 1⟩,
  ⟨R1_s6, 1310, txt!"the State Government under this section shall", txt!"shall", .duty, .governmentOfTheState, .state, 1⟩,
  ⟨R1_s6, 1653, txt!"shall not", txt!"shall not", .prohibition, .nobody, .state, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.AnandMarriageAct1909

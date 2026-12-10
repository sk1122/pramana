import IndiaLaw.Acts.Rules.NationalCommissionForBackwardClassesRepealAct2018.RuleKinds

namespace IndiaLaw.Acts.Rules.NationalCommissionForBackwardClassesRepealAct2018
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the National Commission for Backward Classes (Repeal) Act, 2018. (2) It shall come into force on such date as the Central Government may, by notification in the Official Gazette, appoint."
def R1_s2 : T := txt!"(1) The National Commission for Backward Classes Act, 1993 (27 of 1993) is hereby repealed and the National Commission for Backward Classes constituted under sub-section (1) of section 3 of the said Act shall stand dissolved. (2) The repeal of the National Commission for Backward Classes Act, 1993 (27 of 1993) shall, however, not affect,— (i) the previous operation of the Act so repealed or anything duly done or suffered thereunder; or (ii) any right, privilege, obligation or liability acquired, accrued or incurred under the Act so repealed; or (iii) any penalty, confiscation or punishment incurred in respect of any contravention under the Act so repealed; or (iv) any proceeding or remedy in respect of any such right, privilege, obligation, liability, penalty, confiscation or punishment as aforesaid, and any such proceeding or remedy may be instituted, continued or enforced, and any such penalty, confiscation or punishment may be imposed or made as if that Act had not been repealed. (3) The mention of the particular matters referred to in sub-section (2) shall not be held to prejudice or affect the general application of section 6 of the General Clauses Act, 1897 (10 of 1897) with regard to the effect of repeal. th th 1. 15 August, 2018, vide notification No. S.O. 3988(E), dated 14 August, 2018, see Gazette of India, Extraordinary, Part II, sec. 3(ii). STATEMENT OF OBJECTS AND REASONS The National Commission for Backward Classes was constituted under the National Commission for Backward Classes Act, 1993 which shall examine requests for inclusion of any class of citizens as a backward class in the lists and hear complaints of over-inclusion or under-inclusion of any backward class in such lists and tender such advice to the Central Government as it deems appropriate. The said Act does not empower the Commission to hear the grievances of Other Backward Classes. article 338B in the Constitution, it is proposed to constitute the National Commission for Socially and Educationally Backward Classes. With the constitution of the said Commission as a constitutional body having same functions including power to hear grievances of socially and educationally backward classes, the National Commission for Backward Classes Act, 1993 will become redundant and it needs to be repealed. Accordingly, it is proposed to repeal the National Commission for Backward Classes Act, 1993. THAAWARCHAND GEHLOT. N EW D ELHI; The 29th March, 2017."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .nationalCommissionForBackwardClasses, 1⟩,
  ⟨R1_s1, 27, txt!"the National Commission for Backward Classes (Repeal) Act, 2018. (2) It shall", txt!"shall", .duty, .nationalCommissionForBackwardClasses, .centralGovernment, 1⟩,
  ⟨R1_s2, 95, txt!"the National Commission for Backward Classes constituted under sub-section (1) of section 3 of the said Act shall", txt!"shall", .duty, .nationalCommissionForBackwardClasses, .nobody, 1⟩,
  ⟨R1_s2, 244, txt!"the National Commission for Backward Classes Act, 1993 (27 of 1993) shall", txt!"shall", .duty, .nationalCommissionForBackwardClasses, .nobody, 1⟩,
  ⟨R1_s2, 848, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 939, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 1073, txt!"shall not", txt!"shall not", .prohibition, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 1477, txt!"the National Commission for Backward Classes Act, 1993 which shall", txt!"shall", .duty, .nationalCommissionForBackwardClasses, .citizen, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.NationalCommissionForBackwardClassesRepealAct2018

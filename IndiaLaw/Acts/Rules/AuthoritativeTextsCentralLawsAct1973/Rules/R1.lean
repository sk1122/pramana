import IndiaLaw.Acts.Rules.AuthoritativeTextsCentralLawsAct1973.RuleKinds

namespace IndiaLaw.Acts.Rules.AuthoritativeTextsCentralLawsAct1973
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Authoritative Texts (Central Laws) Act, 1973. (2) It shall come into force on such date as the Central Government may, by notification in the Official Gazette, appoint."
def R1_s2 : T := txt!"A translation in any language (other than Hindi) specified in the Eighth Schedule to the Constitution, published under the authority of the President in the Official Gazette,— (a) of any Central Act or of any Ordinance promulgated by the President, or (b) of any order, rule, regulation or bye-law issued under the Constitution or under any Central Act, shall be deemed to be the authoritative text thereof in such language."
def R1_s3 : T := txt!"(1) The Central Government may, by notification in the Official Gazette, make rules for carrying out the purposes of this Act. (2) Every rule made under this section shall be laid, as soon as may be after it is made, before each House of Parliament, while it is in session, for a total period of thirty days which may be comprised in one session or in two or more successive sessions, and if, before the expiry of the session immediately following the session or the successive sessions aforesaid, both Houses agree in making any modification in the rule or both Houses agree that the rule should not be made, the rule shall thereafter have effect only in such modified form or be of no effect, as the case may be; so, however, that any such modification or annulment shall be without prejudice to the validity of anything previously done under that rule. 1. Subs. by Act 18 of 1988, s. 2, for “authorised translations” (w.e.f. 31-3-1988). 2. Subs. by s. 3, ibid., for “Authorised Translations” (w.e.f. 31-3-1988). 3. 1st July, 1981, vide notification No. S.O. 482(E), dated 15th June, 1981, see Gazette of India, Extraordinary, Part II, sec. 3(ii). 4. Subs. by Act 18 of 1988, s. 4, for “authorised translation” (w.e.f. 31-3-1988)."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s1, 84, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s2, 356, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 4, txt!"The Central Government may", txt!"may", .power, .centralGovernment, .nobody, 1⟩,
  ⟨R1_s3, 166, txt!"shall", txt!"shall", .duty, .nobody, .parliament, 1⟩,
  ⟨R1_s3, 619, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 768, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.AuthoritativeTextsCentralLawsAct1973

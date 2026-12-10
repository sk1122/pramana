import IndiaLaw.Acts.Rules.ContingencyFundOfIndiaAct1950.RuleKinds

namespace IndiaLaw.Acts.Rules.ContingencyFundOfIndiaAct1950
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the Contingency Fund of India Act, 1950."
def R1_s2 : T := txt!"(1) There shall be established a Contingency Fund in the nature of an imprest entitled the Contingency Fund of India, into which shall be paid from and out of the Consolidated Fund of India a sum of fifty crores of rupees: Provided that during the period beginning on the 28th day of July, 1999 and ending on the 31st day of March, 2000, this section shall have effect subject to the modification that for the words “fifty crores of rupees”, the words “five hundred and fifty crores of rupees” shall be substituted. (2) On and from the date on which the Finance Bill, 2005 receives the assent of the President, the sum which shall be paid from and out of the Consolidated Fund of India into the Contingency Fund of India under sub-section (1) shall stand enhanced to five hundred crores of rupees. (3) On and from the date on which the Finance Bill, 2021 receives the assent of the President, the sum which shall be paid from and out of the Consolidated Fund of India into the Contingency Fund of India under sub-section (2) shall stand enhanced to thirty thousand crores of rupees."
def R1_s3 : T := txt!"The Contingency Fund of India shall be held on behalf of the President by a Secretary to the Government of India in the Ministry of Finance, and no advances shall be made out of such fund except for the purposes of meeting unforeseen expenditure pending authorisation of such expenditure by Parliament under appropriations made by law."
def R1_s4 : T := txt!"(1) For the purpose of carrying out the objects of this Act, the Central Government may, by notification in the Official Gazette, make rules regulating all matters connected with or ancillary to the custody of, the payment of moneys into and the withdrawal of moneys from, the Contingency Fund of India. (2) Every rule made under this section shall be laid, as soon as may be after it is made, before each House of Parliament, while it is in session, for a total period of thirty days which may be comprised in one session or in two or more successive sessions, and if, before the expiry of the session immediately following the session or the successive sessions aforesaid, both Houses agree in making any modification in the rule or both Houses agree that the rule should not be made, the rule shall thereafter have effect only in such modified form or be of no effect, as the case may be; so, however, that any such modification or annulment shall be without prejudice to the validity of anything previously done under that rule. STATEMENT OF OBJECTS AND RESONS “Pursuant to Articles 267(1) and 283(1) of the Constitution, this Bill seeks to provide for the establishment of the Contingency Fund of India, and for the custody of, the payment of moneys into and the withdrawal of moneys from, such fund. It is proposed to place a sum of fifteen crores of rupees in the Fund, which will be administered by the Finance Ministry on behalf of the President. The advances will be resumed to the Fund as soon as the necessary supplementary funds have been authorised by Parliament through Supplementary Appropriation Acts or at the end of the Financial Year.” N EW D ELHI ; C.D.DESHMUKH. The 28th July, 1950."

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 4, txt!"There shall be", txt!"There shall be", .establishes, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 129, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 351, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 502, txt!"shall", txt!"shall", .duty, .nobody, .president, 1⟩,
  ⟨R1_s2, 604, txt!"the President, the sum which shall", txt!"shall", .duty, .president, .nobody, 1⟩,
  ⟨R1_s2, 751, txt!"shall", txt!"shall", .duty, .nobody, .president, 1⟩,
  ⟨R1_s2, 886, txt!"the President, the sum which shall", txt!"shall", .duty, .president, .nobody, 1⟩,
  ⟨R1_s2, 1033, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 30, txt!"shall", txt!"shall", .duty, .nobody, .president, 1⟩,
  ⟨R1_s3, 157, txt!"shall", txt!"shall", .duty, .nobody, .parliament, 1⟩,
  ⟨R1_s4, 61, txt!"the Central Government may", txt!"may", .power, .centralGovernment, .nobody, 1⟩,
  ⟨R1_s4, 343, txt!"shall", txt!"shall", .duty, .nobody, .parliament, 1⟩,
  ⟨R1_s4, 796, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 945, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.ContingencyFundOfIndiaAct1950

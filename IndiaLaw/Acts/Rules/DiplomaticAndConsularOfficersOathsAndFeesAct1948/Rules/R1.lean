import IndiaLaw.Acts.Rules.DiplomaticAndConsularOfficersOathsAndFeesAct1948.RuleKinds

namespace IndiaLaw.Acts.Rules.DiplomaticAndConsularOfficersOathsAndFeesAct1948
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the Diplomatic and Consular Officers (Oaths and Fees) Act, 1948."
def R1_s2 : T := txt!"In this Act,— (a) “consular officer” includes consul-general, consul, vice-consul, consular agent, pro-consul and any other person authorised to perform the duties of consul-general, consul, vice-consul or consular agent; (b) “diplomatic officer” means any ambassador, envoy, minister, charge d’affaires, or secretary of embassy or legation; and (c) “prescribed” means prescribed by rules made under this Act. * * * * *"
def R1_s3 : T := txt!"(1) Every diplomatic or consular officer may, in any foreign country or place where he is exercising his functions, administer any oath and take any affidavit and also do any notarial act which any notary public may do within a State; and every oath, affidavit and notarial act administered, sworn or done by or before any such person shall be as effectual as if duly administered, sworn or done by or before any lawful authority in a State. (2) Any document purporting to have affixed, impressed or subscribed thereon or thereto the seal and signature of any person authorised by this Act to administer an oath in testimony of any oath, affidavit or act, being administered, taken or done by or before him, shall be admitted in evidence without proof of the seal or signature being the seal or signature of that person, or of the official character of that person."
def R1_s4 : T := txt!"(1) Whoever swears falsely in any oath or affidavit taken or made in accordance with the provisions of this Act shall be punished with imprisonment for a term which may extend to three years and shall also be liable to fine. (2) Whoever forges or fraudulently alters the seal or signature of any person authorised by or under this Act to administer an oath or tenders in evidence, or otherwise uses, any affidavit having any seal or signature so forged or counterfeited or fraudulently altered knowing the same to be forged, counterfeited or fraudulently altered, shall be punished with imprisonment for a term which may extend to three years and shall also be liable to fine."
def R1_s5 : T := txt!"Any offence under this Act may be inquired into, dealt with, tried and 5 6 punished in any State in which the person charged with the offence was apprehended or is in custody, in the same manner and to the same extent as if the offence had been committed within the State where he was apprehended or is in custody."
def R1_s7 : T := txt!"(1) The Central Government may, from time to time, prescribe the fees to be levied in respect of any matter or thing done by a diplomatic or consular officer in the execution of his office. (2) All such fees shall be levied, accounted for and applied and may be remitted in such manner as may be prescribed. (3) A diplomatic or consular officer shall not, save as may be provided by any rules made in this behalf, ask for or take any fee or reward for or on account of any act or thing, or service done, performed or rendered by him in the execution of his office."
def R1_s8 : T := txt!"(1) Tables of the fees which may, for the time being, be levied under the rules shall be published in such manner and copies thereof shall be issued gratuitously to such persons as may be prescribed. (2) Every consular officer, and every diplomatic officer in any: foreign country or place where there is no consular officer, shall keep exhibited in a conspicuous place in his office a copy of the table of fees to be levied under this Act and shall permit the same to be inspected by any person interested therein."
def R1_s9 : T := txt!"(1) The Central Government may , by notification in the Official Gazette, make rules to carry out the purposes of this Act. (2) In particular and without prejudice to the generality of the foregoing power, such rules may prescribe— (a) the scale of fees leviable under this Act and the manner in which such fees shall be levied and collected; (b) the remuneration, if any, payable to a diplomatic or consular officer in the execution of any of the duties vested in him by this Act; (c) the registers to be kept and the returns to be made in pursuance of this Act; and (d) the manner in which copies of tables of fees may be published and distributed. (3) Every rule made under this Act shall be laid, as soon as may be after it is made, before each House of Parliament while it is in session for a total period of thirty days which may be comprised in one session or in two or more successive sessions, and if, before the expiry of the session immediately following the session or the successive sessions aforesaid, both Houses agree in making any modification in the rule or both Houses agree that the rule should not be made, the rule shall thereafter have effect only in such modified form or be of no effect, as the case may be; so, however, that any such modification or annulment shall be without prejudice to the validity of anything previously done under that rule."

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 43, txt!"includes", txt!"includes", .definition, .nobody, .person, 1⟩,
  ⟨R1_s2, 257, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 379, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 41, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 328, txt!"person shall", txt!"shall", .duty, .person, .state, 1⟩,
  ⟨R1_s3, 556, txt!"any person authorised by this Act to administer an oath in testimony of any oath, affidavit or act, being administered, taken or done by or before him, shall", txt!"shall", .duty, .person, .nobody, 1⟩,
  ⟨R1_s4, 4, txt!"Whoever swears falsely in any oath or affidavit taken or made in accordance with the provisions of this Act shall be punished", txt!"shall be punished", .penalty, .whoever, .nobody, 1⟩,
  ⟨R1_s4, 195, txt!"shall also be liable to fine", txt!"shall also be liable to fine", .penalty, .nobody, .whoever, 1⟩,
  ⟨R1_s4, 564, txt!"shall be punished", txt!"shall be punished", .penalty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 647, txt!"shall also be liable to fine", txt!"shall also be liable to fine", .penalty, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 27, txt!"may", txt!"may", .power, .nobody, .state, 1⟩,
  ⟨R1_s7, 4, txt!"The Central Government may", txt!"may", .power, .centralGovernment, .nobody, 1⟩,
  ⟨R1_s7, 208, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s7, 255, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s7, 345, txt!"shall not", txt!"shall not", .prohibition, .nobody, .nobody, 1⟩,
  ⟨R1_s8, 80, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s8, 133, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s8, 326, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s8, 444, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s9, 4, txt!"The Central Government may", txt!"may", .power, .centralGovernment, .nobody, 1⟩,
  ⟨R1_s9, 217, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s9, 314, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s9, 619, txt!"may", txt!"may", .power, .nobody, .parliament, 1⟩,
  ⟨R1_s9, 688, txt!"shall", txt!"shall", .duty, .nobody, .parliament, 1⟩,
  ⟨R1_s9, 1139, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s9, 1288, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.DiplomaticAndConsularOfficersOathsAndFeesAct1948

import IndiaLaw.Acts.Rules.PowersOfAttorneyAct1882.RuleKinds

namespace IndiaLaw.Acts.Rules.PowersOfAttorneyAct1882
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the Powers-of-Attorney Act, 1882. Local extent.—It applies to the whole of India ****; Commencement.—and it shall come into force on the first day of May, 1882."
def R1_s1A : T := txt!"In this Act, “Power-of-Attorney” includes any instrument empowering a specified person to act for and in the name of the person executing it."
def R1_s2 : T := txt!"The donee of a power-of-attorney may, if he thinks fit, execute or do any *** instrument or thing in and with his own name and signature, and his own seal, where sealing is required, by the authority of the donor of the power; and every *** instrument and thing so executed and done, shall be as effectual in law as if it had been executed or done by the donee of the power in the name, and with the signature and seal, of the donor thereof. This section applies to powers-of-attorney created by instruments executed either before or after this Act comes into force."
def R1_s3 : T := txt!"Any person making or doing any payment or act in good faith, in pursuance of a power -of-attorney, shall not be liable in respect of the payment or act by reason that, before the payment or act, the donor of 5 6 the power had died or become *** of unsound mind, *** or insolvent, or had revoked the 7 8 power, if the fact of death, *** unsoundness of mind, *** insolvency or revocation was not, at the time of the payment or act, known to the person making or doing the same. But this section shall not affect any right against the payee of any person interested in any money so paid; and that person shall have the like rem edy against the payee as he would have had against the payer, if the payment had not been made by him. This section applies only to payments and acts made or done after this Act comes into force."
def R1_s4 : T := txt!"(a) An instrument creating a power-of-attorney, its execution being verified by affidavit, statutory declaration or other sufficient evidence, may, with the affidavit or declaration, if any, be deposited in the High Court or District Court within the local limits of whose jurisdiction the instrument may be. (b) A separate file of instruments so deposited shall be kept; and any person May search that file, and inspect every instrument so deposited; and a certified copy thereof shall be delivered out to him on request. 1. Extended to Dadra and Nagar Haveli by the Dadra and Nagar Haveli (Laws) Regulation, 1963 (Reg. 6 of 1963); s. 2 and the First Schedule extended to Laccadive, minicoy and Amindivi Islands (Laws) Regulation, 1957 (w.e.f. 1-10-1974): vide Reg 8 of 1956, s. 3 and the Schedule and to Pondicherry by the Pondicherry (Extension of Laws) Act, 1968 (26 of 1968). “ 2 . Subs. by Act 3 of 1951, s. 3 and the Sch edule, for xcept P art B States ”. 3 . Ins. by Act 55 of 1982, s. 2 (w.e.f. 22-1 0-1980). 4. The word “assurance” omitted by s. 3, ibid, (w.e.f. 22 -10-1980). 5. The word “lunatic,” omitted by s. 4, ibid. (w.e.f. 22-10-1980). 6. The word “lunacy,” omitted by s. 4, ibid. (w.e.f. 22 -10 -1980). 7. The word “or bankrupt” omitted by s. 4, ibid. (w.e.f. 22-10-1980). 8. The word “bankruptcy,” omitted by s. 4, ibid. (w.e.f. 22-10-1980). * The words “except the State of Jammu and Kashmir” omitted by Act 34 of 2019, s. 95 and the Fifth Schedule (w.e.f. 31-10-2019). (c) A copy of an instrument so deposited may be presented at the office and may be stamped or marked as a certified copy, and, when so stamped or marked, shall become and be a certified copy. (d) A certified copy of an instrument so deposited shall, without further proof, be sufficient evidence of the contents of the instrument and of the dep osit thereof in the High Court or District Court. (e) The High Court may, from time to time, make rules for the purposes of this section, and prescribing, with the concurrence of the State Government, the fees to be taken under clauses (a), (b) and (c). * * * * * (g) This section applies to instruments creating powers-of-attorney executed either before or after this Act comes into force."
def R1_s5 : T := txt!"A married woman of full age shall, by virtue of this Act, have power, as if she were unmarried, by a non-testamentary instrument, to appoint an attorney on her behalf, for the purpose of executing any non-testamentary instrument or doing any other act which she might herself execute or do; and the provisions of this Act, relating to instruments creating powers-of- attorney, shall apply thereto. This section applies only to instruments executed after this Act comes into force. 6. Act 28 of 1866, section 39 repealed. Rep. by the Amending Act, 1891 (12 of 1891), s. 2 and the First Schedule. ________"

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s1, 135, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s1A, 37, txt!"includes", txt!"includes", .definition, .nobody, .person, 1⟩,
  ⟨R1_s2, 33, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 284, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 0, txt!"Any person making or doing any payment or act in good faith, in pursuance of a power -of-attorney, shall not", txt!"shall not", .prohibition, .person, .nobody, 1⟩,
  ⟨R1_s3, 439, txt!"the person making or doing the same. But this section shall not", txt!"shall not", .prohibition, .person, .nobody, 1⟩,
  ⟨R1_s3, 594, txt!"person shall", txt!"shall", .duty, .person, .nobody, 1⟩,
  ⟨R1_s4, 143, txt!"may", txt!"may", .power, .nobody, .highCourt, 1⟩,
  ⟨R1_s4, 234, txt!"Court within the local limits of whose jurisdiction the instrument may", txt!"may", .power, .court, .nobody, 1⟩,
  ⟨R1_s4, 357, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 481, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 1560, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 1595, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 1673, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 1762, txt!"shall", txt!"shall", .duty, .nobody, .highCourt, 1⟩,
  ⟨R1_s4, 1918, txt!"The High Court may", txt!"may", .power, .highCourt, .governmentOfTheState, 1⟩,
  ⟨R1_s5, 28, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 377, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.PowersOfAttorneyAct1882

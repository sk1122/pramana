import IndiaLaw.Acts.Rules.PresidentDischargeOfFunctionsAct1969.RuleKinds

namespace IndiaLaw.Acts.Rules.PresidentDischargeOfFunctionsAct1969
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the President (Discharge of Functions) Act, 1969."
def R1_s2 : T := txt!"In this Act “President”, “Vice-President” and “Second Schedule” shall mean the President of India, the Vice-President of India and the Second Schedule to the Constitution respectively."
def R1_s3 : T := txt!"(1) In the event of the occurrence of vacancies in the offices of both the President and the Vice-President, by reason in each case of death, resignation or removal, or otherwise, the Chief Justice of India or, in his absence, the seniormost Judge of the Supreme Court of India available shall discharge the functions of the President until a new President elected in accordance with the provisions of the Constitution to fill the vacancy in the office of the President enters upon his office or a new Vice-President so elected begins to act as President under article 65 of the Constitution, whichever is earlier. (2) When the Vice-President, while discharging the functions of the President, dies, resigns, or is removed or otherwise ceases to hold office, the Chief Justice of India or, in his absence, the seniormost Judge referred to in sub-section (1) shall discharge the said functions until the President resumes his duties or a new Vice-President is elected as aforesaid, whichever is earlier. (3) When the Vice-President,— (a) while acting as President, or (b) while discharging the functions of the President, is unable to discharge the functions of the President owing to absence, illness or any other cause, the Chief Justice of India or, in his absence, the seniormost Judge referred to in sub-section (1) shall discharge the said functions— (i) in the case referred to in clause (a), until a new President elected as aforesaid enters upon his office or until the Vice-President acting as President resumes his duties, whichever is earlier; (ii) in the case referred to in clause (b), until the President resumes his duties, or the Vice-President resumes his duties, whichever is earlier. (4) The person discharging the functions of the President under this section shall, during, and in respect of, the period while he is so discharging the said functions, have all the powers and immunities of the President and be entitled to such emoluments, allowances and privileges as may be determined by Parliament by law and, until provision in that behalf is so made, such emoluments, allowances and privileges as are specified in the Second Schedule."

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .president, 1⟩,
  ⟨R1_s2, 32, txt!"Vice-President” and “Second Schedule” shall mean", txt!"shall mean", .definition, .vicePresident, .president, 1⟩,
  ⟨R1_s3, 251, txt!"the Supreme Court of India available shall", txt!"shall", .duty, .supremeCourt, .president, 1⟩,
  ⟨R1_s3, 821, txt!"Judge referred to in sub-section (1) shall", txt!"shall", .duty, .judge, .president, 1⟩,
  ⟨R1_s3, 1285, txt!"Judge referred to in sub-section (1) shall", txt!"shall", .duty, .judge, .president, 1⟩,
  ⟨R1_s3, 1751, txt!"the President under this section shall", txt!"shall", .duty, .president, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.PresidentDischargeOfFunctionsAct1969

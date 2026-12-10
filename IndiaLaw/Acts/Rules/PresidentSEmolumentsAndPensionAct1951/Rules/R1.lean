import IndiaLaw.Acts.Rules.PresidentSEmolumentsAndPensionAct1951.RuleKinds

namespace IndiaLaw.Acts.Rules.PresidentSEmolumentsAndPensionAct1951
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the President’s Emoluments and Pension Act, 1951."
def R1_s1A : T := txt!"There shall be paid to the President by way of emoluments 4 5 five lakh rupees per mensem."
def R1_s2 : T := txt!"(1) There shall be paid to every person who ceases to hold office as President, either by the expiration of his term of office or by resignation of his office, a pension of at the rate of fifty per cent. of the emoluments of the President per month for the remainder of his life: * * * * * Provided that if any person before assuming the office of President, has held the office of the Vice-President, such person shall not be entitled to any pension and other benefits under the provisions of the Vice-President’s Pension Act, 1997 (30 of 1997). (2) Subject to any rules that may be made in this behalf, every such person shall, for the remainder of his life, be entitled— 11 12 (a) to the use of a furnished residence (including its maintenance), without payment of rent, two telephones (one for internet and broadband connectivity), one mobile phone with national roaming facility and a motor-car, free of charge or to such car allowance as may be specified in the rules; (b) to secretarial staff consisting of a Private Secretary, one Additional Private Secretary, one Personal Assistant, two Peons and office expenses up to one lakh rupees per annum; (c) to medical attendance and treatment free of charge; (d) to travel anywhere in India, accompanied by one person, by the highest class by air, rail or steamer. Explanation.—For the purposes of this sub-section, “residence” shall have the meaning assigned to it in the Salaries and Allowances of Ministers Act, 1952 (58 of 1952). (2A) Subject to any rules that may be made in this behalf, the spouse of every such person shall, for the remainder of life, be entitled to medical attendance and treatment, free of charge. (3) Where any such person is re-elected to the office of President, such person or the spouse of such person shall not be entitled to any benefit under this section for the period during which such person again holds that office."
def R1_s2A : T := txt!"The spouse of a person who dies— (a) while holding the office of President, or (b) after ceasing to hold office as President either by the expiration of his term of office or by resignation of his office, shall be paid a family pension at the rate of fifty per cent. of pension as is admissible to a retiring President, for the remainder of her life."
def R1_s3 : T := txt!"Subject to any rules that may be made in this behalf, the spouse of a person who dies while holding the office of President shall, for the remainder of life, be entitled to medical attendance and treatment, free of charge."
def R1_s3A : T := txt!"Subject to any rules that may be made in this behalf, the spouse of a person who dies— (a) while holding the office of President, or (b) after ceasing to hold office as President, either on the expiration of his term of office or by resignation of his office, shall be entitled,— (i) to the use of furnished residence (including its maintenance) without payment of licence fee; (ii) to secretarial staff consisting of a Private Secretary and a Peon and office expenses as per actuals, the total expenditure on which shall not exceed twenty thousand rupees per annum; (iii) to a telephone and a motor-car, free of charge or such car allowance for the remainder of his life, as may be specified in the rules; (iv) to travel anywhere in India, in a calendar year to twelve single journeys, by the highest class, by air, rail or steamer, accompanied by a companion or a relative."
def R1_s4 : T := txt!"Any sum payable under this Act shall be charged on the Consolidated Fund of India. 7 8"
def R1_s5 : T := txt!"(1) The Central Government may, by notification in the Official Gazette, make rules for carrying out the purposes of this Act. (2) Every rule made by the Central Government under this Act shall be laid, as soon as may be after it is made, before each House of Parliament, while it is in session, for a total period of thirty days which may be comprised in one session or in two or more successive sessions, and if, before the expiry of the session immediately following the session or the successive sessions aforesaid, both Houses agree in making any modification in the rule or both Houses agree that the rule should not be made, the rule shall thereafter have effect only in such modified form or be of no effect, as the case may be; so, however, that any such modification or annulment shall be without prejudice to the validity of anything previously done under that rule."
def R1_s6 : T := txt!"(1) If any difficulty arises in giving effect to the provisions of this Act, as amended by the President’s Emoluments and Pension (Amendment) Act, 2008 (28 of 2008), the Central Government may, by order, do anything not inconsistent with such provisions for the purpose of removing the difficulty: Provided that no such order shall be made after the expiration of two years from the date on which this Act comes into force. (2) Every order made under sub-section (1) shall be laid before each House of Parliament. STATEMENT OF OBJECTS AND REASONS Whereas it is desirable that some suitable financial provision should be made for Presidents after their retirement, this Bill is introduced to provide for a pension of Rs. 15, 000 per annum, which will be subject to income-tax. The pension will be given to all Presidents after they vacate their office. It will also be allowed to the last Governor-General. The expenditure involved will be a charge on the Consolidated Fund of India. N EW D ELHI : The 18th October, 1950. C. D. DESHMUKH"

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .president, 1⟩,
  ⟨R1_s1A, 0, txt!"There shall be", txt!"There shall be", .establishes, .nobody, .president, 1⟩,
  ⟨R1_s2, 4, txt!"There shall be", txt!"There shall be", .establishes, .nobody, .person, 1⟩,
  ⟨R1_s2, 407, txt!"person shall not", txt!"shall not", .prohibition, .person, .vicePresident, 1⟩,
  ⟨R1_s2, 618, txt!"person shall", txt!"shall", .duty, .person, .nobody, 1⟩,
  ⟨R1_s2, 1391, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 1581, txt!"person shall", txt!"shall", .duty, .person, .president, 1⟩,
  ⟨R1_s2, 1789, txt!"person shall not", txt!"shall not", .prohibition, .person, .nobody, 1⟩,
  ⟨R1_s2A, 117, txt!"President either by the expiration of his term of office or by resignation of his office, shall", txt!"shall", .duty, .president, .nobody, 1⟩,
  ⟨R1_s3, 114, txt!"President shall", txt!"shall", .duty, .president, .nobody, 1⟩,
  ⟨R1_s3A, 171, txt!"President, either on the expiration of his term of office or by resignation of his office, shall be entitled", txt!"shall be entitled", .right, .president, .nobody, 1⟩,
  ⟨R1_s3A, 520, txt!"shall not", txt!"shall not", .prohibition, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 31, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 4, txt!"The Central Government may", txt!"may", .power, .centralGovernment, .nobody, 1⟩,
  ⟨R1_s5, 150, txt!"the Central Government under this Act shall", txt!"shall", .duty, .centralGovernment, .parliament, 1⟩,
  ⟨R1_s5, 641, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 790, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s6, 168, txt!"the Central Government may", txt!"may", .power, .centralGovernment, .nobody, 1⟩,
  ⟨R1_s6, 328, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s6, 469, txt!"shall", txt!"shall", .duty, .nobody, .parliament, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.PresidentSEmolumentsAndPensionAct1951

import IndiaLaw.Acts.Rules.NorthEasternCouncilAct1971.RuleKinds

namespace IndiaLaw.Acts.Rules.NorthEasternCouncilAct1971
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the North-Eastern Council Act, 1971. (2) It shall come into force on such date , being a date not earlier than the day appointed under clause (b) of section 2 of the North-Eastern Areas (Reorganisation) Act, 1971 (81 of 1971), as the Central Government may, by notification in the Official Gazette, appoint."
def R1_s2 : T := txt!"In this Act, unless the context otherwise requires,— (a) “Council” means the North-Eastern Council set up under section 3; (b) “north-eastern area” means the area comprising the States of Arunachal Pradesh, Assam, Manipur, Meghalaya, Mizoram, Nagaland, Sikkim and Tripura;"
def R1_s3 : T := txt!"(1) There shall be a Council to be called the North-Eastern Council which shall consist of the following members, namely:— (i) the person or persons for the time being holding the office of the Governor of the States; (ii) the Chief Ministers of the States of Arunachal Pradesh, Assam, Manipur, Meghalaya, Mizoram, Nagaland, Sikkim and Tripura: Provided that, if there is no Council of Ministers in any State referred to in clause (b), the President may nominate not more than one person to represent such State in the Council for so long as there is no Council of Ministers in such State; (iii) three members to be nominated by the President. (2) Notwithstanding anything contained in sub-section (1), the President may, if he deems it necessary so to do, nominate a Union Minister to be a member of the Council. (3) The President shall nominate the Chairman of the Council. (4) The President may, if he deems it necessary so to do, nominate another member of the Council to act as Vice-Chairman of the Council."
def R1_s4 : T := txt!"(1) The Council shall function as a regional planning body for the north-eastern area. (2) While formulating the regional plans for the north-eastern area, the Council shall give priority to schemes and projects which will benefit two or more States: Provided that in case or Sikkim, the Council shall formulate specific projects and schemes for that State including the review of implementation of such projects and schemes. 1. 1st August, 1972, vide Notifn No. G.S.R. 359(E), dated 25th July, 1972, see Gazette of India, Extraordinary, Part II, sec. 3(i). (3) The Council shall— (a) review, from time to time, the implementation of the projects and schemes included in the regional plan and recommend measures for effecting co-ordination among the Governments of the States concerned in the matter of implementation of such projects and schemes; (b) where a project or scheme is intended to benefit two or more States, recommend the manner in which,— (i) such project or scheme may be executed or implemented and managed or maintained; or (ii) the benefits therefrom may be shared; or (iii) the expenditure thereon may be incurred; * * * * * (d) recommend to the Government of the State concerned or to the Central Government the undertaking of necessary surveys and investigation of projects in any State represented in the Council to facilitate consideration of the feasibility of including new projects in the regional plan. (4) The Council shall review from time to time the measures taken by the States represented in the Council for the maintenance of security and public order therein and recommend to the Governments of the States concerned further measures necessary in this regard. (5) The Council shall have such power as may be delegated to it by the Central Government."
def R1_s5 : T := txt!"(1) The Council shall meet at least twice in a year at such times as the Chairman of the Council may appoint in this behalf and shall, subject to the other provisions of this section, observe such rules of procedure in regard to transaction of business at its meetings as it may lay down from time to time. (2) The Chairman or in his absence the Vice-Chairman, if any, or in the absence of both the Chairman and the Vice-Chairman, any other member chosen by the members present from amongst themselves, shall preside at a meeting of the Council. (3) The proceedings of every meeting of the Council shall be forwarded to the Central Government and also to the Government of each State represented on the Council."
def R1_s6 : T := txt!"In order to assist the Council in the discharge of its functions, each of the Ministries of the Central Government dealing with matters relating to Defence, Finance, Home Affairs Planning and the Department of Development of North-Eastern Region shall nominate an officer to attend the meetings of the Council."
def R1_s7 : T := txt!"(1) The Council shall have a secretarial staff consisting of a Secretary, a Planning Adviser, a Financial Adviser and a Security Adviser and such other officers and employees as the Central Government may, by order, determine. (2) The secretarial staff of the Council shall function under the direction, supervision and control of the Chairman of the Council. (3) The office of the Council shall be located at such place as may be determined by the Council. (4) The administrative expenses of the said office, including the salaries and allowances payable to, or in respect of, members of the secretarial staff of the Council, shall be borne by the Central Government out of the moneys provided by Parliament for the purpose."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s1, 71, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 73, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 158, txt!"means", txt!"means", .definition, .nobody, .state, 1⟩,
  ⟨R1_s3, 4, txt!"There shall be", txt!"There shall be", .establishes, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 74, txt!"shall consist of", txt!"shall consist of", .establishes, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 438, txt!"the President may", txt!"may", .power, .president, .person, 1⟩,
  ⟨R1_s3, 705, txt!"the President may", txt!"may", .power, .president, .union, 1⟩,
  ⟨R1_s3, 820, txt!"The President shall", txt!"shall", .duty, .president, .chairman, 1⟩,
  ⟨R1_s3, 882, txt!"The President may", txt!"may", .power, .president, .chairman, 1⟩,
  ⟨R1_s4, 16, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 168, txt!"shall", txt!"shall", .duty, .nobody, .state, 1⟩,
  ⟨R1_s4, 296, txt!"shall", txt!"shall", .duty, .nobody, .state, 1⟩,
  ⟨R1_s4, 574, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 984, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 1073, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 1121, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 1302, txt!"any State represented in the Council to facilitate consideration of the feasibility of including new projects in the regional plan. (4) The Council shall", txt!"shall", .duty, .state, .nobody, 1⟩,
  ⟨R1_s4, 1634, txt!"the States concerned further measures necessary in this regard. (5) The Council shall", txt!"shall", .duty, .state, .centralGovernment, 1⟩,
  ⟨R1_s5, 16, txt!"shall", txt!"shall", .duty, .nobody, .chairman, 1⟩,
  ⟨R1_s5, 69, txt!"the Chairman of the Council may", txt!"may", .power, .chairman, .nobody, 1⟩,
  ⟨R1_s5, 128, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 421, txt!"Chairman, any other member chosen by the members present from amongst themselves, shall", txt!"shall", .duty, .chairman, .centralGovernment, 1⟩,
  ⟨R1_s5, 598, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s6, 246, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s7, 16, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s7, 178, txt!"the Central Government may, by order, determine. (2) The secretarial staff of the Council shall", txt!"shall", .duty, .centralGovernment, .chairman, 1⟩,
  ⟨R1_s7, 331, txt!"the Chairman of the Council. (3) The office of the Council shall", txt!"shall", .duty, .chairman, .nobody, 1⟩,
  ⟨R1_s7, 627, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.NorthEasternCouncilAct1971

import IndiaLaw.Acts.Rules.MadrasCityCivilCourtAct1892.RuleKinds

namespace IndiaLaw.Acts.Rules.MadrasCityCivilCourtAct1892
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Madras City Civil Court Act, 1892; *** * * * * *"
def R1_s2 : T := txt!"In this Act, unless there is something repugnant in the subject or context,— (1) “City Court” means the Court established under the next following section; (2) “City of Madras” means the area within the local limits for the time being of the ordinary original civil jurisdiction of the High Court; (3) “High Court” means the High Court of Judicature at Madras; and (4) “Small Cause Court” means the Court of Small Causes of Madras."
def R1_s3 : T := txt!"The Local Government may, by notification in the official Gazette, establish a Court, to be called the Madras City Civil Court, with jurisdiction to receive, try and dispose of all suits and other proceedings of a civil nature not exceeding two thousand five hundred rupees in value and arising within the City of Madras, except suits or proceedings which are cognizable— (a) by the High Court as a Court of Admiralty or Vice-Admiralty or as a Colonial Court of Admiralty, or as a Court having testamentary, intestate or matrimonial jurisdiction, or (b) by the Court for the relief of inso0lvent debtors, or (c) by the Small Cause Court."
def R1_s4 : T := txt!"The Local Government may, by notification in the official Gazette, appoint so many persons as it may think fit to be Judges of the City Court; and may, for any misconduct by a like notification, suspend or remove any Judge so appointed."
def R1_s5 : T := txt!"(1) Every person appointed a Judge of the City Court shall be, by virtue of his office, a Judge of the Small Cause Court with respect to cases cognizable by that Court. (2) Every such Judge shall be liable to perform any duties of a Judge of the Small Cause Court which the Chief Justice of the High Court may require him to perform."
def R1_s6 : T := txt!"When the City Court consists of more than one Judge,— (a) each of the Judges may exercise all or any of the powers conferred on the Court by this Act or any other law for the time being in force; Subject to verification 1. The word “and” omitted by Act 17 of 1914, s. 3 and the Second Schedule (w.e.f. 16-9-1914). 2. Sub-section (2) omitted by s. 3 and the Second Schedule, ibid. (w.e.f. 16-9-1914). (b) the Local Government may appoint any one of the Judges to be the principal Judge; and (c) the principal Judge may, from time to time, make such arrangements as he may think fit for the distribution of the business of the Court among the various Judges thereof."
def R1_s7 : T := txt!"(1) The Judge of the City Court, or, when the Court consists of more than on Judge, the principal Judge, may from time to time, with the sanction of the Local Government, appoint as many clerks, bailiffs and other ministerial officers as may be necessary for the administration of justice by the Court and for the exercise and performance of the powers and duties conferred and imposed on it by this Act or any other law for the time being in force. (2) The officers so appointed shall exercise such powers and discharge such duties of a ministerial nature as the said Judge or principal Judge may from time to time direct. (3) The said Judge or principal Judge may, subject to the control of the High Court,— (a) suspend or remove any officer so appointed, or (b) fine any such officer who is guilty of misconduct or neglect in the performance of the duties of his office. (4) Any fine imposed on an officer under sub-section (3) may be deducted from his salary."
def R1_s8 : T := txt!"All questions which arise in suits or other proceedings under this Act in the City Court shall be dealt with and determined according to the law for the time being administered by the High Court in the exercise of its ordinary original civil jurisdiction."
def R1_s9 : T := txt!"When the subject-matter of any suit or other proceeding is land or a house or a garden, its value for the purposes of the jurisdiction conferred on the City Court by this Act shall, subject to the other provisions of this Act, be fixed in manner provided by the Court-fees Act, 1870 (7 of 1870), section 7, clause v."
def R1_s10 : T := txt!"Fees chargeable for serving or executing processes issued by the City Court, or served or executed under its direction or control, shall be such as the High Court may prescribe with the approval of the Governor of Fort St. George in Council ***."
def R1_s11 : T := txt!"The powers conferred by Chapter XXXVI of the Code of Civil Procedure (14 of 1882), on High Courts and District Courts as to the appointment of Receivers may be exercised by the City Court or any Judge thereof."
def R1_s13 : T := txt!"Whenever any suit or proceeding in the City Court is settled by agreement of the parties before issues have been settled or any evidence recorded, half the amount of the institution fees paid by the plaintiff shall be repaid to him by the Court."
def R1_s14 : T := txt!"When, under section 13 of the letters Patent for the High Court, dated the twenty-eight day of December, 1865, or under section 25 of the Code of Civil Procedure (14 of 1882), the High Court has removed for trial by itself any suit from the City Court, fees on the scale for the time being in force in the High Court as a Court of ordinary original civil jurisdiction shall be payable in that Court in respect of the suit and proceedings therein: (w.e.f. 24-2-1914). Provided that, in the levy of any such fees which, according to the practice of the Court, are credited to the Government, credit shall be given to the plaintiff in the suit for any fee which in the City Court he has already paid under the Court-fees Act, 1870, on the plaint."
def R1_s15 : T := txt!"(1) The Court authorized to hear appeals from the City Court shall be the High Court. (2) The period of limitation for an appeal from a decree or order of the City Court shall be the same as that provided by law for an appeal from a decree or order of the High Court in the exercise of its original jurisdiction."
def R1_s16 : T := txt!"Nothing in this Act contained shall affect the original civil jurisdiction of the High Court: Provided that— (1) if any suit or other proceeding is instituted in the High Court which, in the opinion of the Judge who tries the same (whose opinion shall be final), ought to have been instituted in the City Court, no costs shall be allowed to a successful plaintiff, and a successful defendant shall be allowed his costs as between attorney and client; (2) in any suit or other proceeding pending at any time in the High Court, and Judge of such Court may at any stage thereof make an order transferring the same to the City Court if in his opinion such suit or proceeding is within the jurisdiction of that Court and should be tried therein; (3) in any suit or other proceeding so transferred, the Court-fees Act, 1870 (7 of 1870), shall apply, credit being given for any fees levied in the High Court."
def R1_s17 : T := txt!"The City Court shall use a seal of such form and dimensions as may be for the time being prescribed by the local Government."
def R1_s18 : T := txt!"(1) The Judge of the City Court, or, when the Court consists of more than one Judge, the principal Judge, shall, at the commencement of each year, draw up a list of holidays and vacations to be observed in the Court, and shall submit the same for the approval of the Local Government. (2) Such list, when it has received such approval, shall be published in the official Gazette, and the said holidays and vacations shall be observed accordingly. ___________"

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .court, 1⟩,
  ⟨R1_s2, 91, txt!"Court” means", txt!"means", .definition, .court, .nobody, 1⟩,
  ⟨R1_s2, 187, txt!"means", txt!"means", .definition, .nobody, .highCourt, 1⟩,
  ⟨R1_s2, 315, txt!"High Court” means", txt!"means", .definition, .highCourt, .nobody, 1⟩,
  ⟨R1_s2, 398, txt!"Court” means", txt!"means", .definition, .court, .nobody, 1⟩,
  ⟨R1_s3, 10, txt!"Government may", txt!"may", .power, .government, .court, 1⟩,
  ⟨R1_s4, 10, txt!"Government may", txt!"may", .power, .government, .person, 1⟩,
  ⟨R1_s4, 147, txt!"may", txt!"may", .power, .nobody, .judge, 1⟩,
  ⟨R1_s5, 47, txt!"Court shall", txt!"shall", .duty, .court, .judge, 1⟩,
  ⟨R1_s5, 184, txt!"Judge shall be liable to", txt!"shall be liable to", .penalty, .judge, .court, 1⟩,
  ⟨R1_s5, 291, txt!"the High Court may", txt!"may", .power, .highCourt, .nobody, 1⟩,
  ⟨R1_s6, 68, txt!"the Judges may", txt!"may", .power, .judge, .court, 1⟩,
  ⟨R1_s6, 420, txt!"Government may", txt!"may", .power, .government, .judge, 1⟩,
  ⟨R1_s6, 514, txt!"Judge may", txt!"may", .power, .judge, .court, 1⟩,
  ⟨R1_s7, 98, txt!"Judge, may", txt!"may", .power, .judge, .government, 1⟩,
  ⟨R1_s7, 480, txt!"shall", txt!"shall", .duty, .nobody, .judge, 1⟩,
  ⟨R1_s7, 588, txt!"Judge may", txt!"may", .power, .judge, .highCourt, 1⟩,
  ⟨R1_s7, 656, txt!"Judge may", txt!"may", .power, .judge, .highCourt, 1⟩,
  ⟨R1_s7, 933, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s8, 83, txt!"Court shall", txt!"shall", .duty, .court, .highCourt, 1⟩,
  ⟨R1_s9, 157, txt!"Court by this Act shall", txt!"shall", .duty, .court, .nobody, 1⟩,
  ⟨R1_s10, 131, txt!"shall", txt!"shall", .duty, .nobody, .highCourt, 1⟩,
  ⟨R1_s11, 111, txt!"Courts as to the appointment of Receivers may", txt!"may", .power, .court, .judge, 1⟩,
  ⟨R1_s13, 209, txt!"shall", txt!"shall", .duty, .nobody, .court, 1⟩,
  ⟨R1_s14, 320, txt!"a Court of ordinary original civil jurisdiction shall", txt!"shall", .duty, .court, .nobody, 1⟩,
  ⟨R1_s14, 574, txt!"the Government, credit shall", txt!"shall", .duty, .government, .court, 1⟩,
  ⟨R1_s15, 55, txt!"Court shall", txt!"shall", .duty, .court, .highCourt, 1⟩,
  ⟨R1_s15, 164, txt!"Court shall", txt!"shall", .duty, .court, .highCourt, 1⟩,
  ⟨R1_s16, 0, txt!"Nothing in this Act contained shall", txt!"Nothing in this Act contained shall", .saving, .nobody, .highCourt, 1⟩,
  ⟨R1_s16, 204, txt!"the Judge who tries the same (whose opinion shall", txt!"shall", .duty, .judge, .court, 1⟩,
  ⟨R1_s16, 307, txt!"Court, no costs shall", txt!"shall", .duty, .court, .nobody, 1⟩,
  ⟨R1_s16, 394, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s16, 546, txt!"Court may", txt!"may", .power, .court, .nobody, 1⟩,
  ⟨R1_s16, 795, txt!"the Court-fees Act, 1870 (7 of 1870), shall", txt!"shall", .duty, .court, .highCourt, 1⟩,
  ⟨R1_s17, 9, txt!"Court shall", txt!"shall", .duty, .court, .government, 1⟩,
  ⟨R1_s18, 99, txt!"Judge, shall", txt!"shall", .duty, .judge, .court, 1⟩,
  ⟨R1_s18, 221, txt!"shall", txt!"shall", .duty, .nobody, .government, 1⟩,
  ⟨R1_s18, 273, txt!"Government. (2) Such list, when it has received such approval, shall", txt!"shall", .duty, .government, .nobody, 1⟩,
  ⟨R1_s18, 416, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.MadrasCityCivilCourtAct1892

import IndiaLaw.Kernel

namespace IndiaLaw.Bnss.Text
open IndiaLaw

/-- Chapter XIX: TRIAL BEFORE A COURT OF SESSION -/
def chXIX : List SectionText := [
  { num := 248, heading := "Trial to be conducted by Public Prosecutor.", subs := [
      ⟨"", .body, "In every trial before a Court of Session, the prosecution shall be conducted by a Public Prosecutor."⟩] },
  { num := 249, heading := "Opening case for prosecution.", subs := [
      ⟨"", .body, "When the accused appears or is brought before the Court, in pursuance of a commitment of the case under section 232, or under any other law for the time being in force, the prosecutor shall open his case by describing the charge brought against the accused and stating by what evidence he proposes to prove the guilt of the accused."⟩] },
  { num := 250, heading := "Discharge.", subs := [
      ⟨"(1)", .subsection, "The accused may prefer an application for discharge within a period of sixty days from the date of commitment of the case under section 232."⟩,
      ⟨"(2)", .subsection, "If, upon consideration of the record of the case and the documents submitted therewith, and after hearing the submissions of the accused and the prosecution in this behalf, the Judge considers that there is not sufficient ground for proceeding against the accused, he shall discharge the accused and record his reasons for so doing."⟩] },
  { num := 251, heading := "Framing of charge.", subs := [
      ⟨"(1)", .subsection, "If, after such consideration and hearing as aforesaid, the Judge is of opinion that there is ground for presuming that the accused has committed an offence which—"⟩,
      ⟨"(1)(a)", .clause, "is not exclusively triable by the Court of Session, he may, frame a charge against the accused and, by order, transfer the case for trial to the Chief Judicial Magistrate, or any other Judicial Magistrate of the first class and direct the accused to appear before the Chief Judicial Magistrate, or the Judicial Magistrate of the first class, on such date as he deems fit, and thereupon such Magistrate shall try the offence in accordance with the procedure for the trial of warrant-cases instituted on a police report;"⟩,
      ⟨"(1)(b)", .clause, "is exclusively triable by the Court, he shall frame in writing a charge against the accused within a period of sixty days from the date of first hearing on charge."⟩,
      ⟨"(2)", .subsection, "Where the Judge frames any charge under clause (b) of sub-section (1), the charge shall be read and explained to the accused present either physically or through audio-video electronic means and the accused shall be asked whether he pleads guilty of the offence charged or claims to be tried."⟩] },
  { num := 252, heading := "Conviction on plea of guilty.", subs := [
      ⟨"", .body, "If the accused pleads guilty, the Judge shall record the plea and may, in his discretion, convict him thereon."⟩] },
  { num := 253, heading := "Date for prosecution evidence.", subs := [
      ⟨"", .body, "If the accused refuses to plead, or does not plead, or claims to be tried or is not convicted under section 252, the Judge shall fix a date for the examination of witnesses, and may, on the application of the prosecution, issue any process for compelling the attendance of any witness or the production of any document or other thing."⟩] },
  { num := 254, heading := "Evidence for prosecution.", subs := [
      ⟨"(1)", .subsection, "On the date so fixed, the Judge shall proceed to take all such evidence as may be produced in support of the prosecution:"⟩,
      ⟨"(1)/proviso", .proviso, "Provided that evidence of a witness under this sub-section may be recorded by audio-video electronic means."⟩,
      ⟨"(2)", .subsection, "The deposition of evidence of any public servant may be taken through audio-video electronic means."⟩,
      ⟨"(3)", .subsection, "The Judge may, in his discretion, permit the cross-examination of any witness to be deferred until any other witness or witnesses have been examined or recall any witness for further cross-examination."⟩] },
  { num := 255, heading := "Acquittal.", subs := [
      ⟨"", .body, "If, after taking the evidence for the prosecution, examining the accused and hearing the prosecution and the defence on the point, the Judge considers that there is no evidence that the accused committed the offence, the Judge shall record an order of acquittal."⟩] },
  { num := 256, heading := "Entering upon defence.", subs := [
      ⟨"(1)", .subsection, "Where the accused is not acquitted under section 255, he shall be called upon to enter on his defence and adduce any evidence he may have in support thereof."⟩,
      ⟨"(2)", .subsection, "If the accused puts in any written statement, the Judge shall file it with the record."⟩,
      ⟨"(3)", .subsection, "If the accused applies for the issue of any process for compelling the attendance of any witness or the production of any document or thing, the Judge shall issue such process unless he considers, for reasons to be recorded, that such application should be refused on the ground that it is made for the purpose of vexation or delay or for defeating the ends of justice."⟩] },
  { num := 257, heading := "Arguments.", subs := [
      ⟨"", .body, "When the examination of the witnesses (if any) for the defence is complete, the prosecutor shall sum up his case and the accused or his advocate shall be entitled to reply:"⟩,
      ⟨"/proviso", .proviso, "Provided that where any point of law is raised by the accused or his advocate, the prosecution may, with the permission of the Judge, make his submissions with regard to such point of law."⟩] },
  { num := 258, heading := "Judgment of acquittal or conviction.", subs := [
      ⟨"(1)", .subsection, "After hearing arguments and points of law (if any), the Judge shall give a judgment in the case, as soon as possible, within a period of thirty days from the date of completion of arguments, which may be extended to a period of forty-five days for reasons to be recorded in writing."⟩,
      ⟨"(2)", .subsection, "If the accused is convicted, the Judge shall, unless he proceeds in accordance with the provisions of section 401, hear the accused on the questions of sentence, and then pass sentence on him according to law."⟩] },
  { num := 259, heading := "Previous conviction.", subs := [
      ⟨"", .body, "In a case where a previous conviction is charged under the provisions of sub-section (7) of section 234, and the accused does not admit that he has been previously convicted as alleged in the charge, the Judge may, after he has convicted the said accused under section 252 or section 258, take evidence in respect of the alleged previous conviction, and shall record a finding thereon:"⟩,
      ⟨"/proviso", .proviso, "Provided that no such charge shall be read out by the Judge nor shall the accused be asked to plead thereto nor shall the previous conviction be referred to by the prosecution or in any evidence adduced by it, unless and until the accused has been convicted under section 252 or section 258."⟩] },
  { num := 260, heading := "Procedure in cases instituted under sub-section (2) of section 222.", subs := [
      ⟨"(1)", .subsection, "A Court of Session taking cognizance of an offence under sub-section (2) of section 222 shall try the case in accordance with the procedure for the trial of warrant-cases instituted otherwise than on a police report before a Court of Magistrate:"⟩,
      ⟨"(1)/proviso", .proviso, "Provided that the person against whom the offence is alleged to have been committed shall, unless the Court of Session, for reasons to be recorded, otherwise directs, be examined as a witness for the prosecution."⟩,
      ⟨"(2)", .subsection, "Every trial under this section shall be held in camera if either party thereto so desires or if the Court thinks fit so to do."⟩,
      ⟨"(3)", .subsection, "If, in any such case, the Court discharges or acquits all or any of the accused and is of opinion that there was no reasonable cause for making the accusation against them or any of them, it may, by its order of discharge or acquittal, direct the person against whom the offence was alleged to have been committed (other than the President, theVice-President or the Governor of a State or the Administrator of a Union territory) to show cause why he should not pay compensation to such accused or to each or any of such accused, when there are more than one."⟩,
      ⟨"(4)", .subsection, "The Court shall record and consider any cause which may be shown by the person so directed, and if it is satisfied that there was no reasonable cause for making the accusation, it may, for reasons to be recorded, make an order that compensation to such amount not exceeding five thousand rupees, as it may determine, be paid by such person to the accused or to each or any of them."⟩,
      ⟨"(5)", .subsection, "Compensation awarded under sub-section (4) shall be recovered as if it were a fine imposed by a Magistrate."⟩,
      ⟨"(6)", .subsection, "No person who has been directed to pay compensation under sub-section (4) shall, by reason of such order, be exempted from any civil or criminal liability in respect of the complaint made under this section:"⟩,
      ⟨"(6)/proviso", .proviso, "Provided that any amount paid to an accused person under this section shall be taken into account in awarding compensation to such person in any subsequent civil suit relating to the same matter."⟩,
      ⟨"(7)", .subsection, "The person who has been ordered under sub-section (4) to pay compensation may appeal from the order, in so far as it relates to the payment of compensation, to the High Court."⟩,
      ⟨"(8)", .subsection, "When an order for payment of compensation to an accused person is made, the compensation shall not be paid to him before the period allowed for the presentation of the appeal has elapsed, or, if an appeal is presented, before the appeal has been decided. A.—Cases instituted on a police report"⟩] }]

end IndiaLaw.Bnss.Text

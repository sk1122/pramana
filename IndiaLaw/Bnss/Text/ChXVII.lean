import IndiaLaw.Kernel

namespace IndiaLaw.Bnss.Text
open IndiaLaw

/-- Chapter XVII: COMMENCEMENT OF PROCEEDINGS BEFORE MAGISTRATES -/
def chXVII : List SectionText := [
  { num := 227, heading := "Issue of process.", subs := [
      ⟨"(1)", .subsection, "If in the opinion of a Magistrate taking cognizance of an offence there is sufficient ground for proceeding, and the case appears to be—"⟩,
      ⟨"(1)(a)", .clause, "a summons-case, he shall issue summons to the accused for his attendance; or"⟩,
      ⟨"(1)(b)", .clause, "a warrant-case, he may issue a warrant, or, if he thinks fit, a summons, for causing the accused to be brought or to appear at a certain time before such Magistrate or (if he has no jurisdiction himself) some other Magistrate having jurisdiction:"⟩,
      ⟨"(1)(b)/proviso", .proviso, "Provided that summons or warrants may also be issued through electronic means."⟩,
      ⟨"(2)", .subsection, "No summons or warrant shall be issued against the accused under sub-section (1) until a list of the prosecution witnesses has been filed."⟩,
      ⟨"(3)", .subsection, "In a proceeding instituted upon a complaint made in writing, every summons or warrant issued under sub-section (1) shall be accompanied by a copy of such complaint."⟩,
      ⟨"(4)", .subsection, "When by any law for the time being in force any process-fees or other fees are payable, no process shall be issued until the fees are paid and, if such fees are not paid within a reasonable time, the Magistrate may dismiss the complaint."⟩,
      ⟨"(5)", .subsection, "Nothing in this section shall be deemed to affect the provisions of section 90."⟩] },
  { num := 228, heading := "Magistrate may dispense with personal attendance of accused.", subs := [
      ⟨"(1)", .subsection, "Whenever a Magistrate issues a summons, he may, if he sees reason so to do, dispense with the personal attendance of the accused and permit him to appear by his advocate."⟩,
      ⟨"(2)", .subsection, "But the Magistrate inquiring into or trying the case may, in his discretion, at any stage of the proceedings, direct the personal attendance of the accused, and, if necessary, enforce such attendance in the manner hereinbefore provided."⟩] },
  { num := 229, heading := "Special summons in cases of petty offence.", subs := [
      ⟨"(1)", .subsection, "If, in the opinion of a Magistrate taking cognizance of a petty offence, the case may be summarily disposed of under section 283 or section 284, the Magistrate shall, except where he is, for reasons to be recorded in writing of a contrary opinion, issue summons to the accused requiring him either to appear in person or by an advocate before the Magistrate on a specified date, or if he desires to plead guilty to the charge without appearing before the Magistrate, to transmit before the specified date, by post or by messenger to the Magistrate, the said plea in writing and the amount of fine specified in the summons or if he desires to appear by an advocate and to plead guilty to the charge through such advocate, to authorise, in writing, the advocate to plead guilty to the charge on his behalf and to pay the fine through such advocate:"⟩,
      ⟨"(1)/proviso", .proviso, "Provided that the amount of the fine specified in such summons shall not exceed five thousand rupees."⟩,
      ⟨"(2)", .subsection, "For the purposes of this section, \"petty offence\" means any offence punishable only with fine not exceeding five thousand rupees, but does not include any offence so punishable under the Motor Vehicles Act, 1988, or under any other law which provides for convicting the accused person in his absence on a plea of guilty."⟩,
      ⟨"(3)", .subsection, "The State Government may, by notification, specially empower any Magistrate to exercise the powers conferred by sub-section (1) in relation to any offence which is compoundable under section 359 or any offence punishable with imprisonment for a term not exceeding three months, or with fine, or with both where the Magistrate is of opinion that, having regard to the facts and circumstances of the case, the imposition of fine only would meet the ends of justice."⟩] },
  { num := 230, heading := "Supply to accused of copy of police report and other documents.", subs := [
      ⟨"", .body, "In any case where the proceeding has been instituted on a police report, the Magistrate shall without delay, and in no case beyond fourteen days from the date of production or appearance of the accused, furnish to the accused and the victim (if represented by an advocate) free of cost, a copy of each of the following:—"⟩,
      ⟨"(i)", .subclause, "the police report;"⟩,
      ⟨"(ii)", .subclause, "the first information report recorded under section 173;"⟩,
      ⟨"(iii)", .subclause, "the statements recorded under sub-section (3) of section 180 of all persons whom the prosecution proposes to examine as its witnesses, excluding therefrom any part in regard to which a request for such exclusion has been made by the police officer under sub-section (7) of section 193;"⟩,
      ⟨"(iv)", .subclause, "the confessions and statements, if any, recorded under section 183;"⟩,
      ⟨"(v)", .subclause, "any other document or relevant extract thereof forwarded to the Magistrate with the police report under sub-section (6) of section 193:"⟩,
      ⟨"(v)/proviso", .proviso, "Provided that the Magistrate may, after perusing any such part of a statement as is referred to in clause (iii) and considering the reasons given by the police officer for the request, direct that a copy of that part of the statement or of such portion thereof as the Magistrate thinks proper, shall be furnished to the accused:"⟩,
      ⟨"(v)/proviso/proviso", .proviso, "Provided further that if the Magistrate is satisfied that any such document is voluminous, he shall, instead of furnishing the accused and the victim (if represented by an advocate) with a copy thereof, may furnish the copies through electronic means or direct that he will only be allowed to inspect it either personally or through an advocate in Court:"⟩,
      ⟨"(v)/proviso/proviso/proviso", .proviso, "Provided also that supply of documents in electronic form shall be considered as duly furnished."⟩] },
  { num := 231, heading := "Supply of copies of statements and documents to accused in other cases triable by Court of Session.", subs := [
      ⟨"", .body, "Where, in a case instituted otherwise than on a police report, it appears to the Magistrate issuing process under section 227 that the offence is triable exclusively by the Court of Session, the Magistrate shall forthwith furnish to the accused, free of cost, a copy of each of the following:—"⟩,
      ⟨"(i)", .subclause, "the statements recorded under section 223 or section 225, of all persons examined by the Magistrate;"⟩,
      ⟨"(ii)", .subclause, "the statements and confessions, if any, recorded under section 180 or section 183;"⟩,
      ⟨"(iii)", .subclause, "any documents produced before the Magistrate on which the prosecution proposes to rely:"⟩,
      ⟨"(iii)/proviso", .proviso, "Provided that if the Magistrate is satisfied that any such document is voluminous, he shall, instead of furnishing the accused with a copy thereof, direct that he will only be allowed to inspect it either personally or through an advocate in Court:"⟩,
      ⟨"(iii)/proviso/proviso", .proviso, "Provided further that supply of documents in electronic form shall be considered as duly furnished."⟩] },
  { num := 232, heading := "Commitment of case to Court of Session when offence is triable exclusively by it.", subs := [
      ⟨"", .body, "When in a case instituted on a police report or otherwise, the accused appears or is brought before the Magistrate and it appears to the Magistrate that the offence is triable exclusively by the Court of Session, he shall—"⟩,
      ⟨"(a)", .clause, "commit, after complying with the provisions of section 230 or section 231 the case to the Court of Session, and subject to the provisions of this Sanhita relating to bail, remand the accused to custody until such commitment has been made;"⟩,
      ⟨"(b)", .clause, "subject to the provisions of this Sanhita relating to bail, remand the accused to custody during, and until the conclusion of, the trial;"⟩,
      ⟨"(c)", .clause, "send to that Court the record of the case and the documents and articles, if any, which are to be produced in evidence;"⟩,
      ⟨"(d)", .clause, "notify the Public Prosecutor of the commitment of the case to the Court of Session:"⟩,
      ⟨"(d)/proviso", .proviso, "Provided that the proceedings under this section shall be completed within a period of ninety days from the date of taking cognizance, and such period may be extended by the Magistrate for a period not exceeding one hundred and eighty days for the reasons to be recorded in writing:"⟩,
      ⟨"(d)/proviso/proviso", .proviso, "Provided further that any application filed before the Magistrate by the accused or the victim or any person authorised by such person in a case triable by Court of Session, shall be forwarded to the Court of Session with the committal of the case."⟩] },
  { num := 233, heading := "Procedure to be followed when there is a complaint case and police investigation in respect of same offence.", subs := [
      ⟨"(1)", .subsection, "When in a case instituted otherwise than on a police report (hereinafter referred to as a complaint case), it is made to appear to the Magistrate, during the course of the inquiry or trial held by him, that an investigation by the police is in progress in relation to the offence which is the subject-matter of the inquiry or trial held by him, the Magistrate shall stay the proceedings of such inquiry or trial and call for a report on the matter from the police officer conducting the investigation."⟩,
      ⟨"(2)", .subsection, "If a report is made by the investigating police officer under section 193 and on such report cognizance of any offence is taken by the Magistrate against any person who is an accused in the complaint case, the Magistrate shall inquire into or try together the complaint case and the case arising out of the police report as if both the cases were instituted on a police report."⟩,
      ⟨"(3)", .subsection, "If the police report does not relate to any accused in the complaint case or if the Magistrate does not take cognizance of any offence on the police report, he shall proceed with the inquiry or trial, which was stayed by him, in accordance with the provisions of this Sanhita. A.—Form of charges"⟩] }]

end IndiaLaw.Bnss.Text

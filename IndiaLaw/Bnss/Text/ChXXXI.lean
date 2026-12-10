import IndiaLaw.Kernel

namespace IndiaLaw.Bnss.Text
open IndiaLaw

/-- Chapter XXXI: APPEALS -/
def chXXXI : List SectionText := [
  { num := 413, heading := "No appeal to lie unless otherwise provided.", subs := [
      ⟨"", .body, "No appeal shall lie from any judgment or order of a Criminal Court except as provided for by this Sanhita or by any other law for the time being in force:"⟩,
      ⟨"/proviso", .proviso, "Provided that the victim shall have a right to prefer an appeal against any order passed by the Court acquitting the accused or convicting for a lesser offence or imposing inadequate compensation, and such appeal shall lie to the Court to which an appeal ordinarily lies against the order of conviction of such Court."⟩] },
  { num := 414, heading := "Appeal from orders requiring security or refusal to accept or rejecting surety for keeping peace or good behaviour.", subs := [
      ⟨"", .body, "Any person,—"⟩,
      ⟨"(i)", .subclause, "who has been ordered under section 136 to give security for keeping the peace or for good behaviour; or"⟩,
      ⟨"(ii)", .subclause, "who is aggrieved by any order refusing to accept or rejecting a surety under section 140, may appeal against such order to the Court of Session:"⟩,
      ⟨"(ii)/proviso", .proviso, "Provided that nothing in this section shall apply to persons the proceedings against whom are laid before a Sessions Judge in accordance with the provisions of sub-section (2) or sub-section (4) of section 141."⟩] },
  { num := 415, heading := "Appeals from convictions.", subs := [
      ⟨"(1)", .subsection, "Any person convicted on a trial held by a High Court in its extraordinary original criminal jurisdiction may appeal to the Supreme Court."⟩,
      ⟨"(2)", .subsection, "Any person convicted on a trial held by a Sessions Judge or an Additional Sessions Judge or on a trial held by any other Court in which a sentence of imprisonment for more than seven years has been passed against him or against any other person convicted at the same trial, may appeal to the High Court."⟩,
      ⟨"(3)", .subsection, "Save as otherwise provided in sub-section (2), any person,—"⟩,
      ⟨"(3)(a)", .clause, "convicted on a trial held by Magistrate of the first class, or of the second class; or"⟩,
      ⟨"(3)(b)", .clause, "sentenced under section 364; or"⟩,
      ⟨"(3)(c)", .clause, "in respect of whom an order has been made or a sentence has been passed under section 401 by any Magistrate, may appeal to the Court of Session."⟩,
      ⟨"(4)", .subsection, "When an appeal has been filed against a sentence passed under section 64, section 65, section 66, section 67, section 68, section 70 or section 71 of the Bharatiya Nyaya Sanhita, 2023, the appeal shall be disposed of within a period of six months from the date of filing of such appeal."⟩] },
  { num := 416, heading := "No appeal in certain cases when accused pleads guilty.", subs := [
      ⟨"", .body, "Notwithstanding anything in section 415, where an accused person has pleaded guilty and has been convicted on such plea, there shall be no appeal,—"⟩,
      ⟨"(i)", .subclause, "if the conviction is by a High Court; or"⟩,
      ⟨"(ii)", .subclause, "if the conviction is by a Court of Session or Magistrate of the first or second class, except as to the extent or legality of the sentence."⟩] },
  { num := 417, heading := "No appeal in petty cases.", subs := [
      ⟨"", .body, "Notwithstanding anything in section 415, there shall be no appeal by a convicted person in any of the following cases, namely:—"⟩,
      ⟨"(a)", .clause, "where a High Court passes only a sentence of imprisonment for a term not exceeding three months or of fine not exceeding one thousand rupees, or of both such imprisonment and fine;"⟩,
      ⟨"(b)", .clause, "where a Court of Session passes only a sentence of imprisonment for a term not exceeding three months or of fine not exceeding two hundred rupees, or of both such imprisonment and fine;"⟩,
      ⟨"(c)", .clause, "where a Magistrate of the first class passes only a sentence of fine not exceeding one hundred rupees; or"⟩,
      ⟨"(d)", .clause, "where, in a case tried summarily, a Magistrate empowered to act under section 283 passes only a sentence of fine not exceeding two hundred rupees:"⟩,
      ⟨"(d)/proviso", .proviso, "Provided that an appeal may be brought against any such sentence if any other punishment is combined with it, but such sentence shall not be appealable merely on the ground—"⟩,
      ⟨"(d)/proviso(i)", .subclause, "that the person convicted is ordered to furnish security to keep the peace; or"⟩,
      ⟨"(d)/proviso(ii)", .subclause, "that a direction for imprisonment in default of payment of fine is included in the sentence; or"⟩,
      ⟨"(d)/proviso(iii)", .subclause, "that more than one sentence of fine is passed in the case, if the total amount of fine imposed does not exceed the amount hereinbefore specified in respect of the case."⟩] },
  { num := 418, heading := "Appeal by State Government against sentence.", subs := [
      ⟨"(1)", .subsection, "Save as otherwise provided in sub-section (2), the State Government may, in any case of conviction on a trial held by any Court other than a High Court, direct the Public Prosecutor to present an appeal against the sentence on the ground of its inadequacy—"⟩,
      ⟨"(1)(a)", .clause, "to the Court of Session, if the sentence is passed by the Magistrate; and"⟩,
      ⟨"(1)(b)", .clause, "to the High Court, if the sentence is passed by any other Court."⟩,
      ⟨"(2)", .subsection, "If such conviction is in a case in which the offence has been investigated by any agency empowered to make investigation into an offence under any Central Act other than this Sanhita, the Central Government may also direct the Public Prosecutor to present an appeal against the sentence on the ground of its inadequacy—"⟩,
      ⟨"(2)(a)", .clause, "to the Court of Session, if the sentence is passed by the Magistrate; and"⟩,
      ⟨"(2)(b)", .clause, "to the High Court, if the sentence is passed by any other Court."⟩,
      ⟨"(3)", .subsection, "When an appeal has been filed against the sentence on the ground of its inadequacy, the Court of Session or, as the case may be, the High Court shall not enhance the sentence except after giving to the accused a reasonable opportunity of showing cause against such enhancement and while showing cause, the accused may plead for his acquittal or for the reduction of the sentence."⟩,
      ⟨"(4)", .subsection, "When an appeal has been filed against a sentence passed under section 64, section 65, section 66, section 67, section 68, section 70 or section 71 of the Bharatiya Nyaya Sanhita, 2023, the appeal shall be disposed of within a period of six months from the date of filing of such appeal."⟩] },
  { num := 419, heading := "Appeal in case of acquittal.", subs := [
      ⟨"(1)", .subsection, "Save as otherwise provided in sub-section (2), and subject to the provisions of sub-sections (3) and (5),—"⟩,
      ⟨"(1)(a)", .clause, "the District Magistrate may, in any case, direct the Public Prosecutor to present an appeal to the Court of Session from an order of acquittal passed by a Magistrate in respect of a cognizable and non-bailable offence;"⟩,
      ⟨"(1)(b)", .clause, "the State Government may, in any case, direct the Public Prosecutor to present an appeal to the High Court from an original or appellate order of acquittal passed by any Court other than a High Court not being an order under clause (a) or an order of acquittal passed by the Court of Session in revision."⟩,
      ⟨"(2)", .subsection, "If such an order of acquittal is passed in a case in which the offence has been investigated by any agency empowered to make investigation into an offence under any Central Act other than this Sanhita, the Central Government may, subject to the provisions of sub-section (3), also direct the Public Prosecutor to present an appeal—"⟩,
      ⟨"(2)(a)", .clause, "to the Court of Session, from an order of acquittal passed by a Magistrate in respect of a cognizable and non-bailable offence;"⟩,
      ⟨"(2)(b)", .clause, "to the High Court from an original or appellate order of an acquittal passed by any Court other than a High Court not being an order under clause (a) or an order of acquittal passed by the Court of Session in revision."⟩,
      ⟨"(3)", .subsection, "No appeal to the High Court under sub-section (1) or sub-section (2) shall be entertained except with the leave of the High Court."⟩,
      ⟨"(4)", .subsection, "If such an order of acquittal is passed in any case instituted upon complaint and the High Court, on an application made to it by the complainant in this behalf, grants special leave to appeal from the order of acquittal, the complainant may present such an appeal to the High Court."⟩,
      ⟨"(5)", .subsection, "No application under sub-section (4) for the grant of special leave to appeal from an order of acquittal shall be entertained by the High Court after the expiry of six months, where the complainant is a public servant, and sixty days in every other case, computed from the date of that order of acquittal."⟩,
      ⟨"(6)", .subsection, "If, in any case, the application under sub-section (4) for the grant of special leave to appeal from an order of acquittal is refused, no appeal from that order of acquittal shall lie under sub-section (1) or under sub-section (2)."⟩] },
  { num := 420, heading := "Appeal against conviction by High Court in certain cases.", subs := [
      ⟨"", .body, "Where the High Court has, on appeal, reversed an order of acquittal of an accused person and convicted him and sentenced him to death or to imprisonment for life or to imprisonment for a term of ten years or more, he may appeal to the Supreme Court."⟩] },
  { num := 421, heading := "Special right of appeal in certain cases.", subs := [
      ⟨"", .body, "Notwithstanding anything in this Chapter, when more persons than one are convicted in one trial, and an appealable judgment or order has been passed in respect of any of such persons, all or any of the persons convicted at such trial shall have a right of appeal."⟩] },
  { num := 422, heading := "Appeal to Court of Session how heard.", subs := [
      ⟨"(1)", .subsection, "Subject to the provisions of sub-section (2), an appeal to the Court of Session or Sessions Judge shall be heard by the Sessions Judge or by an Additional Sessions Judge:"⟩,
      ⟨"(1)/proviso", .proviso, "Provided that an appeal against a conviction on a trial held by a Magistrate of the second class may be heard and disposed of by the Chief Judicial Magistrate."⟩,
      ⟨"(2)", .subsection, "An Additional Sessions Judge or a Chief Judicial Magistrate shall hear only such appeals as the Sessions Judge of the division may, by general or special order, make over to him or as the High Court may, by special order, direct him to hear."⟩] },
  { num := 423, heading := "Petition of appeal.", subs := [
      ⟨"", .body, "Every appeal shall be made in the form of a petition in writing presented by the appellant or his advocate, and every such petition shall (unless the Court to which it is presented otherwise directs) be accompanied by a copy of the judgment or order appealed against."⟩] },
  { num := 424, heading := "Procedure when appellant in jail.", subs := [
      ⟨"", .body, "If the appellant is in jail, he may present his petition of appeal and the copies accompanying the same to the officer in charge of the jail, who shall thereupon forward such petition and copies to the proper Appellate Court."⟩] },
  { num := 425, heading := "Summary dismissal of appeal.", subs := [
      ⟨"(1)", .subsection, "If upon examining the petition of appeal and copy of the judgment received under section 423 or section 424, the Appellate Court considers that there is no sufficient ground for interfering, it may dismiss the appeal summarily:"⟩,
      ⟨"(1)/proviso", .proviso, "Provided that—"⟩,
      ⟨"(1)/proviso(a)", .clause, "no appeal presented under section 423 shall be dismissed unless the appellant or his advocate has had a reasonable opportunity of being heard in support of the same;"⟩,
      ⟨"(1)/proviso(b)", .clause, "no appeal presented under section 424 shall be dismissed except after giving the appellant a reasonable opportunity of being heard in support of the same, unless the Appellate Court considers that the appeal is frivolous or that the production of the accused in custody before the Court would involve such inconvenience as would be disproportionate in the circumstances of the case;"⟩,
      ⟨"(1)/proviso(c)", .clause, "no appeal presented under section 424 shall be dismissed summarily until the period allowed for preferring such appeal has expired."⟩,
      ⟨"(2)", .subsection, "Before dismissing an appeal under this section, the Court may call for the record of the case."⟩,
      ⟨"(3)", .subsection, "Where the Appellate Court dismissing an appeal under this section is a Court of Session or of the Chief Judicial Magistrate, it shall record its reasons for doing so."⟩,
      ⟨"(4)", .subsection, "Where an appeal presented under section 424 has been dismissed summarily under this section and the Appellate Court finds that another petition of appeal duly presented under section 423 on behalf of the same appellant has not been considered by it, that Court may, notwithstanding anything contained in section 434, if satisfied that it is necessary in the interests of justice so to do, hear and dispose of such appeal in accordance with law."⟩] },
  { num := 426, heading := "Procedure for hearing appeals not dismissed summarily.", subs := [
      ⟨"(1)", .subsection, "If the Appellate Court does not dismiss the appeal summarily, it shall cause notice of the time and place at which such appeal will be heard to be given—"⟩,
      ⟨"(1)(i)", .subclause, "to the appellant or his advocate;"⟩,
      ⟨"(1)(ii)", .subclause, "to such officer as the State Government may appoint in this behalf;"⟩,
      ⟨"(1)(iii)", .subclause, "if the appeal is from a judgment of conviction in a case instituted upon complaint, to the complainant;"⟩,
      ⟨"(1)(iv)", .subclause, "if the appeal is under section 418 or section 419, to the accused, and shall also furnish such officer, complainant and accused with a copy of the grounds of appeal."⟩,
      ⟨"(2)", .subsection, "The Appellate Court shall then send for the record of the case, if such record is not already available in that Court, and hear the parties:"⟩,
      ⟨"(2)/proviso", .proviso, "Provided that if the appeal is only as to the extent or the legality of the sentence, the Court may dispose of the appeal without sending for the record."⟩,
      ⟨"(3)", .subsection, "Where the only ground for appeal from a conviction is the alleged severity of the sentence, the appellant shall not, except with the leave of the Court, urge or be heard in support of any other ground."⟩] },
  { num := 427, heading := "Powers of Appellate Court.", subs := [
      ⟨"", .body, "After perusing such record and hearing the appellant or his advocate, if he appears, and the Public Prosecutor if he appears, and in case of an appeal under section 418 or section 419, the accused, if he appears, the Appellate Court may, if it considers that there is no sufficient ground for interfering, dismiss the appeal, or may—"⟩,
      ⟨"(a)", .clause, "in an appeal from an order of acquittal, reverse such order and direct that further inquiry be made, or that the accused be re-tried or committed for trial, as the case may be, or find him guilty and pass sentence on him according to law;"⟩,
      ⟨"(b)", .clause, "in an appeal from a conviction—"⟩,
      ⟨"(b)(i)", .subclause, "reverse the finding and sentence and acquit or discharge the accused, or order him to be re-tried by a Court of competent jurisdiction subordinate to such Appellate Court or committed for trial; or"⟩,
      ⟨"(b)(ii)", .subclause, "alter the finding, maintaining the sentence; or"⟩,
      ⟨"(b)(iii)", .subclause, "with or without altering the finding, alter the nature or the extent, or the nature and extent, of the sentence, but not so as to enhance the same;"⟩,
      ⟨"(c)", .clause, "in an appeal for enhancement of sentence—"⟩,
      ⟨"(c)(i)", .subclause, "reverse the finding and sentence and acquit or discharge the accused or order him to be re-tried by a Court competent to try the offence; or"⟩,
      ⟨"(c)(ii)", .subclause, "alter the finding maintaining the sentence; or"⟩,
      ⟨"(c)(iii)", .subclause, "with or without altering the finding, alter the nature or the extent, or, the nature and extent, of the sentence, so as to enhance or reduce the same;"⟩,
      ⟨"(d)", .clause, "in an appeal from any other order, alter or reverse such order;"⟩,
      ⟨"(e)", .clause, "make any amendment or any consequential or incidental order that may be just or proper:"⟩,
      ⟨"(e)/proviso", .proviso, "Provided that the sentence shall not be enhanced unless the accused has had an opportunity of showing cause against such enhancement:"⟩,
      ⟨"(e)/proviso/proviso", .proviso, "Provided further that the Appellate Court shall not inflict greater punishment for the offence which in its opinion the accused has committed, than might have been inflicted for that offence by the Court passing the order or sentence under appeal."⟩] },
  { num := 428, heading := "Judgments of subordinate Appellate Court.", subs := [
      ⟨"", .body, "The rules contained in Chapter XXIX as to the judgment of a Criminal Court of original jurisdiction shall apply, so far as may be practicable, to the judgment in appeal of a Court of Session or Chief Judicial Magistrate:"⟩,
      ⟨"/proviso", .proviso, "Provided that, unless the Appellate Court otherwise directs, the accused shall not be brought up, or required to attend, to hear judgment delivered."⟩] },
  { num := 429, heading := "Order of High Court on appeal to be certified to lower Court.", subs := [
      ⟨"(1)", .subsection, "Whenever a case is decided on appeal by the High Court under this Chapter, it shall certify its judgment or order to the Court by which the finding, sentence or order appealed against was recorded or passed and if such Court is that of a Judicial Magistrate other than the Chief Judicial Magistrate, the High Court's judgment or order shall be sent through the Chief Judicial Magistrate, and if such Court is that of an Executive Magistrate, the High Court's judgment or order shall be sent through the District Magistrate."⟩,
      ⟨"(2)", .subsection, "The Court to which the High Court certifies its judgment or order shall thereupon make such orders as are conformable to the judgment or order of the High Court; and if necessary, the record shall be amended in accordance therewith."⟩] },
  { num := 430, heading := "Suspension of sentence pending appeal; release of appellant on bail.", subs := [
      ⟨"(1)", .subsection, "Pending any appeal by a convicted person, the Appellate Court may, for reasons to be recorded by it in writing, order that the execution of the sentence or order appealed against be suspended and, also, if he is in confinement, that he be released on bail, or on his own bond or bail bond:"⟩,
      ⟨"(1)/proviso", .proviso, "Provided that the Appellate Court shall, before releasing on his own bond or bail bond a convicted person who is convicted of an offence punishable with death or imprisonment for life or imprisonment for a term of not less than ten years, shall give opportunity to the Public Prosecutor for showing cause in writing against such release:"⟩,
      ⟨"(1)/proviso/proviso", .proviso, "Provided further that in cases where a convicted person is released on bail it shall be open to the Public Prosecutor to file an application for the cancellation of the bail."⟩,
      ⟨"(2)", .subsection, "The power conferred by this section on an Appellate Court may be exercised also by the High Court in the case of an appeal by a convicted person to a Court subordinate thereto."⟩,
      ⟨"(3)", .subsection, "Where the convicted person satisfies the Court by which he is convicted that he intends to present an appeal, the Court shall,—"⟩,
      ⟨"(3)(i)", .subclause, "where such person, being on bail, is sentenced to imprisonment for a term not exceeding three years; or"⟩,
      ⟨"(3)(ii)", .subclause, "where the offence of which such person has been convicted is a bailable one, and he is on bail, order that the convicted person be released on bail, unless there are special reasons for refusing bail, for such period as will afford sufficient time to present the appeal and obtain the orders of the Appellate Court under sub-section (1); and the sentence of imprisonment shall, so long as he is so released on bail, be deemed to be suspended."⟩,
      ⟨"(4)", .subsection, "When the appellant is ultimately sentenced to imprisonment for a term or to imprisonment for life, the time during which he is so released shall be excluded in computing the term for which he is so sentenced."⟩] },
  { num := 431, heading := "Arrest of accused in appeal from acquittal.", subs := [
      ⟨"", .body, "When an appeal is presented under section 419, the High Court may issue a warrant directing that the accused be arrested and brought before it or any subordinate Court, and the Court before which he is brought may commit him to prison pending the disposal of the appeal or admit him to bail."⟩] },
  { num := 432, heading := "Appellate Court may take further evidence or direct it to be taken.", subs := [
      ⟨"(1)", .subsection, "In dealing with any appeal under this Chapter, the Appellate Court, if it thinks additional evidence to be necessary, shall record its reasons and may either take such evidence itself, or direct it to be taken by a Magistrate or, when the Appellate Court is a High Court, by a Court of Session or a Magistrate."⟩,
      ⟨"(2)", .subsection, "When the additional evidence is taken by the Court of Session or the Magistrate, it or he shall certify such evidence to the Appellate Court, and such Court shall thereupon proceed to dispose of the appeal."⟩,
      ⟨"(3)", .subsection, "The accused or his advocate shall have the right to be present when the additional evidence is taken."⟩,
      ⟨"(4)", .subsection, "The taking of evidence under this section shall be subject to the provisions of Chapter XXV, as if it were an inquiry."⟩] },
  { num := 433, heading := "Procedure where Judges of Court of appeal are equally divided.", subs := [
      ⟨"", .body, "When an appeal under this Chapter is heard by a High Court before a Bench of Judges and they are divided in opinion, the appeal, with their opinions, shall be laid before another Judge of that Court, and that Judge, after such hearing as he thinks fit, shall deliver his opinion, and the judgment or order shall follow that opinion:"⟩,
      ⟨"/proviso", .proviso, "Provided that if one of the Judges constituting the Bench, or, where the appeal is laid before another Judge under this section, that Judge, so requires, the appeal shall be re-heard and decided by a larger Bench of Judges."⟩] },
  { num := 434, heading := "Finality of judgments and orders on appeal.", subs := [
      ⟨"", .body, "Judgments and orders passed by an Appellate Court upon an appeal shall be final, except in the cases provided for in section 418, section 419, sub-section (4) of section 425 or Chapter XXXII:"⟩,
      ⟨"/proviso", .proviso, "Provided that notwithstanding the final disposal of an appeal against conviction in any case, the Appellate Court may hear and dispose of, on the merits,—"⟩,
      ⟨"/proviso(a)", .clause, "an appeal against acquittal under section 419, arising out of the same case; or"⟩,
      ⟨"/proviso(b)", .clause, "an appeal for the enhancement of sentence under section 418, arising out of the same case."⟩] },
  { num := 435, heading := "Abatement of appeals.", subs := [
      ⟨"(1)", .subsection, "Every appeal under section 418 or section 419 shall finally abate on the death of the accused."⟩,
      ⟨"(2)", .subsection, "Every other appeal under this Chapter (except an appeal from a sentence of fine) shall finally abate on the death of the appellant:"⟩,
      ⟨"(2)/proviso", .proviso, "Provided that where the appeal is against a conviction and sentence of death or of imprisonment, and the appellant dies during the pendency of the appeal, any of his near relatives may, within thirty days of the death of the appellant, apply to the Appellate Court for leave to continue the appeal; and if leave is granted, the appeal shall not abate."⟩,
      ⟨"(2)/expl1", .explanation, "In this section, \"near relative\" means a parent, spouse, lineal descendant, brother or sister."⟩] }]

end IndiaLaw.Bnss.Text

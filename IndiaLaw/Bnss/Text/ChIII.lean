import IndiaLaw.Kernel

namespace IndiaLaw.Bnss.Text
open IndiaLaw

/-- Chapter III: POWER OF COURTS -/
def chIII : List SectionText := [
  { num := 21, heading := "Courts by which offences are triable.", subs := [
      ⟨"", .body, "Subject to the other provisions of this Sanhita,—"⟩,
      ⟨"(a)", .clause, "any offence under the Bharatiya Nyaya Sanhita, 2023 may be tried by—"⟩,
      ⟨"(a)(i)", .subclause, "the High Court; or"⟩,
      ⟨"(a)(ii)", .subclause, "the Court of Session; or"⟩,
      ⟨"(a)(iii)", .subclause, "any other Court by which such offence is shown in the First Schedule to be triable:"⟩,
      ⟨"(a)(iii)/proviso", .proviso, "Provided that any offence under section 64, section 65, section 66, section 67, section 68, section 69, section 70 or section 71 of the Bharatiya Nyaya Sanhita, 2023 shall be tried as far as practicable by a Court presided over by a woman;"⟩,
      ⟨"(b)", .clause, "any offence under any other law shall, when any Court is mentioned in this behalf in such law, be tried by such Court and when no Court is so mentioned, may be tried by—"⟩,
      ⟨"(b)(i)", .subclause, "the High Court; or"⟩,
      ⟨"(b)(ii)", .subclause, "any other Court by which such offence is shown in the First Schedule to be triable."⟩] },
  { num := 22, heading := "Sentences which High Courts and Sessions Judges may pass.", subs := [
      ⟨"(1)", .subsection, "A High Court may pass any sentence authorised by law."⟩,
      ⟨"(2)", .subsection, "A Sessions Judge or Additional Sessions Judge may pass any sentence authorised by law; but any sentence of death passed by any such Judge shall be subject to confirmation by the High Court."⟩] },
  { num := 23, heading := "Sentences which Magistrates may pass.", subs := [
      ⟨"(1)", .subsection, "The Court of a Chief Judicial Magistrate may pass any sentence authorised by law except a sentence of death or of imprisonment for life or of imprisonment for a term exceeding seven years."⟩,
      ⟨"(2)", .subsection, "The Court of a Magistrate of the first class may pass a sentence of imprisonment for a term not exceeding three years, or of fine not exceeding fifty thousand rupees, or of both, or of community service."⟩,
      ⟨"(3)", .subsection, "The Court of Magistrate of the second class may pass a sentence of imprisonment for a term not exceeding one year, or of fine not exceeding ten thousand rupees, or of both, or of community service."⟩,
      ⟨"(3)/expl1", .explanation, "\"Community service\" shall mean the work which the Court may order a convict to perform as a form of punishment that benefits the community, for which he shall not be entitled to any remuneration."⟩] },
  { num := 24, heading := "Sentence of imprisonment in default of fine.", subs := [
      ⟨"(1)", .subsection, "The Court of a Magistrate may award such term of imprisonment in default of payment of fine as is authorised by law:"⟩,
      ⟨"(1)/proviso", .proviso, "Provided that the term—"⟩,
      ⟨"(1)/proviso(a)", .clause, "is not in excess of the powers of the Magistrate under section 23;"⟩,
      ⟨"(1)/proviso(b)", .clause, "shall not, where imprisonment has been awarded as part of the substantive sentence, exceed one-fourth of the term of imprisonment which the Magistrate is competent to inflict as punishment for the offence otherwise than as imprisonment in default of payment of the fine."⟩,
      ⟨"(2)", .subsection, "The imprisonment awarded under this section may be in addition to a substantive sentence of imprisonment for the maximum term awardable by the Magistrate under section 23."⟩] },
  { num := 25, heading := "Sentence in cases of conviction of several offences at one trial.", subs := [
      ⟨"(1)", .subsection, "When a person is convicted at one trial of two or more offences, the Court may, subject to the provisions of section 9 of the Bharatiya Nyaya Sanhita, 2023, sentence him for such offences, to the several punishments prescribed therefor which such Court is competent to inflict and the Court shall, considering the gravity of offences, order such punishments to run concurrently or consecutively."⟩,
      ⟨"(2)", .subsection, "In the case of consecutive sentences, it shall not be necessary for the Court by reason only of the aggregate punishment for the several offences being in excess of the punishment which it is competent to inflict on conviction of a single offence, to send the offender for trial before a higher Court:"⟩,
      ⟨"(2)/proviso", .proviso, "Provided that—"⟩,
      ⟨"(2)/proviso(a)", .clause, "in no case shall such person be sentenced to imprisonment for a longer period than twenty years;"⟩,
      ⟨"(2)/proviso(b)", .clause, "the aggregate punishment shall not exceed twice the amount of punishment which the Court is competent to inflict for a single offence."⟩,
      ⟨"(3)", .subsection, "For the purpose of appeal by a convicted person, the aggregate of the consecutive sentences passed against him under this section shall be deemed to be a single sentence."⟩] },
  { num := 26, heading := "Mode of conferring powers.", subs := [
      ⟨"(1)", .subsection, "In conferring powers under this Sanhita, the High Court or the State Government, as the case may be, may, by order, empower persons specially by name or in virtue of their offices or classes of officials generally be their official titles."⟩,
      ⟨"(2)", .subsection, "Every such order shall take effect from the date on which it is communicated to the person so empowered."⟩] },
  { num := 27, heading := "Powers of officers appointed.", subs := [
      ⟨"", .body, "Whenever any person holding an office in the service of Government who has been invested by the High Court or the State Government with any powers under this Sanhita throughout any local area is appointed to an equal or higher office of the same nature, within a like local area under the same State Government, he shall, unless the High Court or the State Government, as the case may be, otherwise directs, or has otherwise directed, exercise the same powers in the local area in which he is so appointed."⟩] },
  { num := 28, heading := "Withdrawal of powers.", subs := [
      ⟨"(1)", .subsection, "The High Court or the State Government, as the case may be, may withdraw all or any of the powers conferred by it under this Sanhita on any person or by any officer subordinate to it."⟩,
      ⟨"(2)", .subsection, "Any powers conferred by the Chief Judicial Magistrate or by the District Magistrate may be withdrawn by the respective Magistrate by whom such powers were conferred."⟩] },
  { num := 29, heading := "Powers of Judges and Magistrates exercisable by their successors-in- office.", subs := [
      ⟨"(1)", .subsection, "Subject to the other provisions of this Sanhita, the powers and duties of a Judge or Magistrate may be exercised or performed by his successor-in-office."⟩,
      ⟨"(2)", .subsection, "When there is any doubt as to who is the successor-in-office, the Sessions Judge shall determine by order in writing the Judge who shall, for the purposes of this Sanhita or of any proceedings or order thereunder, be deemed to be the successor-in-office."⟩,
      ⟨"(3)", .subsection, "When there is any doubt as to who is the successor-in-office of any Magistrate, the Chief Judicial Magistrate, or the District Magistrate, as the case may be, shall determine by order in writing the Magistrate who shall, for the purpose of this Sanhita or of any proceedings or order thereunder, be deemed to be the successor-in-office of such Magistrate."⟩] }]

end IndiaLaw.Bnss.Text

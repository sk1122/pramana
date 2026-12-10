import IndiaLaw.Kernel

namespace IndiaLaw.Bnss.Text
open IndiaLaw

/-- Chapter XIV: JURISDICTION OF THE CRIMINAL COURTS IN INQUIRIES AND TRIALS -/
def chXIV : List SectionText := [
  { num := 197, heading := "Ordinary place of inquiry and trial.", subs := [
      ⟨"", .body, "Every offence shall ordinarily be inquired into and tried by a Court within whose local jurisdiction it was committed."⟩] },
  { num := 198, heading := "Place of inquiry or trial.", subs := [
      ⟨"(a)", .clause, "When it is uncertain in which of several local areas an offence was committed; or"⟩,
      ⟨"(b)", .clause, "where an offence is committed partly in one local area and partly in another; or"⟩,
      ⟨"(c)", .clause, "where an offence is a continuing one, and continues to be committed in more local areas than one; or"⟩,
      ⟨"(d)", .clause, "where it consists of several acts done in different local areas, it may be inquired into or tried by a Court having jurisdiction over any of such local areas."⟩] },
  { num := 199, heading := "Offence triable where act is done or consequence ensues.", subs := [
      ⟨"", .body, "When an act is an offence by reason of anything which has been done and of a consequence which has ensued, the offence may be inquired into or tried by a Court within whose local jurisdiction such thing has been done or such consequence has ensued."⟩] },
  { num := 200, heading := "Place of trial where act is an offence by reason of relation to other offence.", subs := [
      ⟨"", .body, "When an act is an offence by reason of its relation to any other act which is also an offence or which would be an offence if the doer were capable of committing an offence, the first-mentioned offence may be inquired into or tried by a Court within whose local jurisdiction either act was done."⟩] },
  { num := 201, heading := "Place of trial in case of certain offences.", subs := [
      ⟨"(1)", .subsection, "Any offence of dacoity, or of dacoity with murder, of belonging to a gang of dacoits, or of escaping from custody, may be inquired into or tried by a Court within whose local jurisdiction the offence was committed or the accused person is found."⟩,
      ⟨"(2)", .subsection, "Any offence of kidnapping or abduction of a person may be inquired into or tried by a Court within whose local jurisdiction the person was kidnapped or abducted or was conveyed or concealed or detained."⟩,
      ⟨"(3)", .subsection, "Any offence of theft, extortion or robbery may be inquired into or tried by a Court within whose local jurisdiction the offence was committed or the stolen property which is the subject of the offence was possessed by any person committing it or by any person who received or retained such property knowing or having reason to believe it to be stolen property."⟩,
      ⟨"(4)", .subsection, "Any offence of criminal misappropriation or of criminal breach of trust may be inquired into or tried by a Court within whose local jurisdiction the offence was committed or any part of the property which is the subject of the offence was received or retained, or was required to be returned or accounted for, by the accused person."⟩,
      ⟨"(5)", .subsection, "Any offence which includes the possession of stolen property may be inquired into or tried by a Court within whose local jurisdiction the offence was committed or the stolen property was possessed by any person who received or retained it knowing or having reason to believe it to be stolen property."⟩] },
  { num := 202, heading := "Offences committed by means of electronic communications, letters, etc.", subs := [
      ⟨"(1)", .subsection, "Any offence which includes cheating, may, if the deception is practised by means of electronic communications or letters or telecommunication messages, be inquired into or tried by any Court within whose local jurisdiction such electronic communications or letters or messages were sent or were received; and any offence of cheating and dishonestly inducing delivery of property may be inquired into or tried by a Court within whose local jurisdiction the property was delivered by the person deceived or was received by the accused person."⟩,
      ⟨"(2)", .subsection, "Any offence punishable under section 82 of the Bharatiya Nyaya Sanhita, 2023 may be inquired into or tried by a Court within whose local jurisdiction the offence was committed or the offender last resided with his or her spouse by the first marriage, or the wife by the first marriage has taken up permanent residence after the commission of the offence."⟩] },
  { num := 203, heading := "Offence committed on journey or voyage.", subs := [
      ⟨"", .body, "When an offence is committed whilst the person by or against whom, or the thing in respect of which, the offence is committed is in the course of performing a journey or voyage, the offence may be inquired into or tried by a Court through or into whose local jurisdiction that person or thing passed in the course of that journey or voyage."⟩] },
  { num := 204, heading := "Place of trial for offences triable together.", subs := [
      ⟨"", .body, "Where—"⟩,
      ⟨"(a)", .clause, "the offences committed by any person are such that he may be charged with, and tried at one trial for, each such offence by virtue of the provisions of section 242, section 243 or section 244; or"⟩,
      ⟨"(b)", .clause, "the offence or offences committed by several persons are such that they may be charged with and tried together by virtue of the provisions of section 246, the offences may be inquired into or tried by any Court competent to inquire into or try any of the offences."⟩] },
  { num := 205, heading := "Power to order cases to be tried in different sessions divisions.", subs := [
      ⟨"", .body, "Notwithstanding anything contained in the preceding provisions of this Chapter, the State Government may direct that any case or class of cases committed for trial in any district may be tried in any sessions division:"⟩,
      ⟨"/proviso", .proviso, "Provided that such direction is not repugnant to any direction previously issued by the High Court or the Supreme Court under the Constitution, or under this Sanhita or any other law for the time being in force."⟩] },
  { num := 206, heading := "High Court to decide, in case of doubt, district where inquiry or trial shall take place.", subs := [
      ⟨"", .body, "Where two or more Courts have taken cognizance of the same offence and a question arises as to which of them ought to inquire into or try that offence, the question shall be decided—"⟩,
      ⟨"(a)", .clause, "if the Courts are subordinate to the same High Court, by that High Court;"⟩,
      ⟨"(b)", .clause, "if the Courts are not subordinate to the same High Court, by the High Court within the local limits of whose appellate criminal jurisdiction the proceedings were first commenced, and thereupon all other proceedings in respect of that offence shall be discontinued."⟩] },
  { num := 207, heading := "Power to issue summons or warrant for offence committed beyond local jurisdiction.", subs := [
      ⟨"(1)", .subsection, "When a Magistrate of the first class sees reason to believe that any person within his local jurisdiction has committed outside such jurisdiction (whether within or outside India) an offence which cannot, under the provisions of sections 197 to 205 (both inclusive), or any other law for the time being in force, be inquired into or tried within such jurisdiction but is under any law for the time being in force triable in India, such Magistrate may inquire into the offence as if it had been committed within such local jurisdiction and compel such person in the manner hereinbefore provided to appear before him, and send such person to the Magistrate having jurisdiction to inquire into or try such offence, or, if such offence is not punishable with death or imprisonment for life and such person is ready and willing to give bail to the satisfaction of the Magistrate acting under this section, take a bond or bail bond for his appearance before the Magistrate having such jurisdiction."⟩,
      ⟨"(2)", .subsection, "When there are more Magistrates than one having such jurisdiction and the Magistrate acting under this section cannot satisfy himself as to the Magistrate to or before whom such person should be sent or bound to appear, the case shall be reported for the orders of the High Court."⟩] },
  { num := 208, heading := "Offence committed outside India.", subs := [
      ⟨"", .body, "When an offence is committed outside India—"⟩,
      ⟨"(a)", .clause, "by a citizen of India, whether on the high seas or elsewhere; or"⟩,
      ⟨"(b)", .clause, "by a person, not being such citizen, on any ship or aircraft registered in India, he may be dealt with in respect of such offence as if it had been committed at any place within India at which he may be found or where the offence is registered in India:"⟩,
      ⟨"(b)/proviso", .proviso, "Provided that notwithstanding anything in any of the preceding sections of this Chapter, no such offence shall be inquired into or tried in India except with the previous sanction of the Central Government."⟩] },
  { num := 209, heading := "Receipt of evidence relating to offences committed outside India.", subs := [
      ⟨"", .body, "When any offence alleged to have been committed in a territory outside India is being inquired into or tried under the provisions of section 208, the Central Government may, if it thinks fit, direct that copies of depositions made or exhibits produced, either in physical form or in electronic form, before a judicial officer, in or for that territory or before a diplomatic or consular representative of India in or for that territory shall be received as evidence by the Court holding such inquiry or trial in any case in which such Court might issue a commission for taking evidence as to the matters to which such depositions or exhibits relate."⟩] }]

end IndiaLaw.Bnss.Text

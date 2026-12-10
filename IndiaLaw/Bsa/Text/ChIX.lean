import IndiaLaw.Kernel

namespace IndiaLaw.Bsa.Text
open IndiaLaw

/-- Chapter IX: OF WITNESSES -/
def chIX : List SectionText := [
  { num := 124, heading := "Who may testify.", subs := [
      ⟨"", .body, "All persons shall be competent to testify unless the Court considers that they are prevented from understanding the questions put to them, or from giving rational answers to those questions, by tender years, extreme old age, disease, whether of body or mind, or any other cause of the same kind."⟩,
      ⟨"/expl1", .explanation, "A person of unsound mind is not incompetent to testify, unless he is prevented by his unsoundness of mind from understanding the questions put to him and giving rational answers to them."⟩] },
  { num := 125, heading := "Witness unable to communicate verbally.", subs := [
      ⟨"", .body, "A witness who is unable to speak may give his evidence in any other manner in which he can make it intelligible, as by writing or by signs; but such writing must be written and the signs made in open Court and evidence so given shall be deemed to be oral evidence:"⟩,
      ⟨"/proviso", .proviso, "Provided that if the witness is unable to communicate verbally, the Court shall take the assistance of an interpreter or a special educator in recording the statement, and such statement shall be videographed."⟩] },
  { num := 126, heading := "Competency of husband and wife as witnesses in certain cases.", subs := [
      ⟨"(1)", .subsection, "In all civil proceedings the parties to the suit, and the husband or wife of any party to the suit, shall be competent witnesses."⟩,
      ⟨"(2)", .subsection, "In criminal proceedings against any person, the husband or wife of such person, respectively, shall be a competent witness."⟩] },
  { num := 127, heading := "Judges and Magistrates.", subs := [
      ⟨"", .body, "No Judge or Magistrate shall, except upon the special order of some Court to which he is subordinate, be compelled to answer any question as to his own conduct in Court as such Judge or Magistrate, or as to anything which came to his knowledge in Court as such Judge or Magistrate; but he may be examined as to other matters which occurred in his presence whilst he was so acting."⟩,
      ⟨"/ill(a)", .illustration, "A, on his trial before the Court of Session, says that a deposition was improperly taken by B, the Magistrate. B cannot be compelled to answer questions as to this, except upon the special order of a superior Court."⟩,
      ⟨"/ill(b)", .illustration, "A is accused before the Court of Session of having given false evidence before B, a Magistrate. B cannot be asked what A said, except upon the special order of the superior Court."⟩,
      ⟨"/ill(c)", .illustration, "A is accused before the Court of Session of attempting to murder a police officer whilst on his trial before B, a Sessions Judge. B may be examined as to what occurred."⟩] },
  { num := 128, heading := "Communications during marriage.", subs := [
      ⟨"", .body, "No person who is or has been married, shall be compelled to disclose any communication made to him during marriage by any person to whom he is or has been married; nor shall he be permitted to disclose any such communication, unless the person who made it, or his representative in interest, consents, except in suits between married persons, or proceedings in which one married person is prosecuted for any crime committed against the other."⟩] },
  { num := 129, heading := "Evidence as to affairs of State.", subs := [
      ⟨"", .body, "No one shall be permitted to give any evidence derived from unpublished official records relating to any affairs of State, except with the permission of the officer at the head of the department concerned, who shall give or withhold such permission as he thinks fit."⟩] },
  { num := 130, heading := "Official communications.", subs := [
      ⟨"", .body, "No public officer shall be compelled to disclose communications made to him in official confidence, when he considers that the public interests would suffer by the disclosure."⟩] },
  { num := 131, heading := "Information as to commission of offences.", subs := [
      ⟨"", .body, "No Magistrate or police officer shall be compelled to say when he got any information as to the commission of any offence, and no revenue officer shall be compelled to say when he got any information as to the commission of any offence against the public revenue."⟩,
      ⟨"/expl1", .explanation, "\"revenue officer\" means any officer employed in or about the business of any branch of the public revenue."⟩] },
  { num := 132, heading := "Professional communications.", subs := [
      ⟨"(1)", .subsection, "No advocate, shall at any time be permitted, unless with his client's express consent, to disclose any communication made to him in the course and for the purpose of his service as such advocate, by or on behalf of his client, or to state the contents or condition of any document with which he has become acquainted in the course and for the purpose of his professional service, or to disclose any advice given by him to his client in the course and for the purpose of such service:"⟩,
      ⟨"(1)/proviso", .proviso, "Provided that nothing in this section shall protect from disclosure of—"⟩,
      ⟨"(1)/proviso(a)", .clause, "any such communication made in furtherance of any illegal purpose;"⟩,
      ⟨"(1)/proviso(b)", .clause, "any fact observed by any advocate, in the course of his service as such, showing that any crime or fraud has been committed since the commencement of his service."⟩,
      ⟨"(2)", .subsection, "It is immaterial whether the attention of such advocate referred to in the proviso to sub-section (1), was or was not directed to such fact by or on behalf of his client."⟩,
      ⟨"(2)/expl1", .explanation, "The obligation stated in this section continues after the professional service has ceased."⟩,
      ⟨"(2)/expl1/ill(a)", .illustration, "A, a client, says to B, an advocate—\"I have committed forgery, and I wish you to defend me\". As the defence of a man known to be guilty is not a criminal purpose, this communication is protected from disclosure."⟩,
      ⟨"(2)/expl1/ill(b)", .illustration, "A, a client, says to B, an advocate—\"I wish to obtain possession of property by the use of a forged deed on which I request you to sue\". This communication, being made in furtherance of a criminal purpose, is not protected from disclosure."⟩,
      ⟨"(2)/expl1/ill(c)", .illustration, "A, being charged with embezzlement, retains B, an advocate, to defend him. In the course of the proceedings, B observes that an entry has been made in A's account book, charging A with the sum said to have been embezzled, which entry was not in the book at the commencement of his professional service. This being a fact observed by B in the course of his service, showing that a fraud has been committed since the commencement of the proceedings, it is not protected from disclosure."⟩,
      ⟨"(3)", .subsection, "The provisions of this section shall apply to interpreters, and the clerks or employees of advocates."⟩] },
  { num := 133, heading := "Privilege not waived by volunteering evidence.", subs := [
      ⟨"", .body, "If any party to a suit gives evidence therein at his own instance or otherwise, he shall not be deemed to have consented thereby to such disclosure as is mentioned in section 132; and, if any party to a suit or proceeding calls any such advocate, as a witness, he shall be deemed to have consented to such disclosure only if he questions such advocate, on matters which, but for such question, he would not be at liberty to disclose."⟩] },
  { num := 134, heading := "Confidential communication with legal advisers.", subs := [
      ⟨"", .body, "No one shall be compelled to disclose to the Court any confidential communication which has taken place between him and his legal adviser, unless he offers himself as a witness, in which case he may be compelled to disclose any such communications as may appear to the Court necessary to be known in order to explain any evidence which he has given, but no others."⟩] },
  { num := 135, heading := "Production of title-deeds of witness not a party.", subs := [
      ⟨"", .body, "No witness who is not a party to a suit shall be compelled to produce his title-deeds to any property, or any document in virtue of which he holds any property as pledgee or mortgagee or any document the production of which might tend to criminate him, unless he has agreed in writing to produce them with the person seeking the production of such deeds or some person through whom he claims."⟩] },
  { num := 136, heading := "Production of documents or electronic records which another person, having possession, could refuse to produce.", subs := [
      ⟨"", .body, "No one shall be compelled to produce documents in his possession or electronic records under his control, which any other person would be entitled to refuse to produce if they were in his possession or control, unless such last-mentioned person consents to their production."⟩] },
  { num := 137, heading := "Witness not excused from answering on ground that answer will criminate.", subs := [
      ⟨"", .body, "A witness shall not be excused from answering any question as to any matter relevant to the matter in issue in any suit or in any civil or criminal proceeding, upon the ground that the answer to such question will criminate, or may tend directly or indirectly to criminate, such witness, or that it will expose, or tend directly or indirectly to expose, such witness to a penalty or forfeiture of any kind:"⟩,
      ⟨"/proviso", .proviso, "Provided that no such answer, which a witness shall be compelled to give, shall subject him to any arrest or prosecution, or be proved against him in any criminal proceeding, except a prosecution forgiving false evidence by such answer."⟩] },
  { num := 138, heading := "Accomplice.", subs := [
      ⟨"", .body, "An accomplice shall be a competent witness against an accused person; and a conviction is not illegal if it proceeds upon the corroborated testimony of an accomplice."⟩] },
  { num := 139, heading := "Number of witnesses.", subs := [
      ⟨"", .body, "No particular number of witnesses shall in any case be required for the proof of any fact."⟩] }]

end IndiaLaw.Bsa.Text

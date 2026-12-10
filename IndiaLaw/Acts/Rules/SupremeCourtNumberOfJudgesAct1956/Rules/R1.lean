import IndiaLaw.Acts.Rules.SupremeCourtNumberOfJudgesAct1956.RuleKinds

namespace IndiaLaw.Acts.Rules.SupremeCourtNumberOfJudgesAct1956
open IndiaLaw.Txt

def R1_s1 : T := txt!"This act may be called the Supreme Court (Number of Judges) Act, 1956."
def R1_s2 : T := txt!"The maximum number of Judges of the Supreme Court, excluding the Chief Justice of India, shall be thirty-seven. STATEMENT OF OBJECTS AND REASONS “Under Article 124 of the Constitution the Supreme Court shall consist of a Chief Justice and, until Parliament by law prescribes a larger number, of not more than seven other Judges. The present strength of this Court is the maximum permissible under this article and an increase in the number of Judges is possible only by Parliamentary legislation. The Chief Justice of India has pointed out that in view of the larger number of constitutional appeals coming up for decision before the Court it is necessary to have a constitutional bench sitting practically all the time and a constitutional bench has to have five Judges in view of the requirement of Article 145 (3). Other benches of the Supreme Court should ordinarily consist of a minimum of three Judges, since they will generally be hearing appeals from various High Courts disposed of by two or more Judges. The increase in the volume of work of the Supreme Court requires that there should be two such benches, instead of one as at present, functioning throughout the year and for this purpose three more Judges require to be appointed. The present Bill seeks to meet this end.” N EW D ELHI ; The 27th July, 1956. G. B. PANT"

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .supremeCourt, 1⟩,
  ⟨R1_s2, 61, txt!"the Chief Justice of India, shall", txt!"shall", .duty, .chiefJusticeOfIndia, .supremeCourt, 1⟩,
  ⟨R1_s2, 186, txt!"the Supreme Court shall consist of", txt!"shall consist of", .establishes, .supremeCourt, .chiefJustice, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.SupremeCourtNumberOfJudgesAct1956

import IndiaLaw.Acts.Rules.FatalAccidentsAct1855.RuleKinds

namespace IndiaLaw.Acts.Rules.FatalAccidentsAct1855
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Fatal Accidents Act, 1855. (2) It extends to the whole of India ***. 1A. Suit for compensation to the family of a person for loss occasioned to it by his death by actionable wrong.—Whenever the death of a person shall be caused by wrongful act, neglect or default, and the act, neglect or default is such as would (if death had not ensured) have entitled the party injured to maintain an action and recover damages in respect thereof, the party who would have been liable if death had not ensued, shall be liable to an action or suit for damages, notwithstanding the death of the person injured and although the death shall have been caused under such circumstances as amount in law to felony or other crime. ** * Every such action or suit shall be for the benefit of the wife, husband, parent and child, if any, of the person whose death shall have been so caused, and shall be brought by and in the name of the executor, administrator or representative of the person deceased; and in every such action, the Court may give such damages as it may think proportioned to the loss resulting from such death to the parties respectively, for whom and for whose benefit such action shall be brought, and the amount so recovered, after deducting all costs and expenses, including the costs not recovered from the defendant, shall be divided amongst the before-mentioned parties, or any of them, in such shares as the Court by its judgment or decree shall direct."
def R1_s2 : T := txt!"Provided always that not more than one action or suit shall be brought for, and in respect of the same subject-matter of complaint ***: Claim for loss to the estate may be added.—Provided that, in any such action or suit, the executor, administrator or representative of the deceased may insert a claim for, and recover any pecuniary loss to the estate of the deceased occasioned by such wrongful act, neglect or default, which sum, when recovered, shall be deemed part of the assets of the estate of the deceased."
def R1_s3 : T := txt!"The plaint in any such action or suit shall give a full particular of the person or persons for the whom, or on whose behalf, such action or suit shall be brought, and of the nature of the claim in respect of which damages shall be sought to be recovered. 1. The Act has been extended to Laccadive, Minicoy and Amindivi Islands by Reg. 8 of 1965, s. 3 and Sch., and to the Union territory of Pondicherry by Act 26 of 1968, s. 3 and Sch. (w.e.f. 31-10- 2019)."
def R1_s5 : T := txt!"The following words and expressions are intended to have the meanings hereby assigned to them respectively, so far as such meanings are not excluded by the context or by the nature of the subject-matter; that is to say *** the word “person”, shall apply to bodies politic and corporate; and the word \"parent\" shall include father and mother and grand-father and grand-mother; and the word \"child\" shall include son and daughter, and grand-son and grand-daughter and step-son and step-daughter. _________"

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .person, 1⟩,
  ⟨R1_s1, 236, txt!"a person shall", txt!"shall", .duty, .person, .nobody, 1⟩,
  ⟨R1_s1, 530, txt!"shall be liable to", txt!"shall be liable to", .penalty, .nobody, .person, 1⟩,
  ⟨R1_s1, 609, txt!"the person injured and although the death shall", txt!"shall", .duty, .person, .nobody, 1⟩,
  ⟨R1_s1, 773, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s1, 849, txt!"the person whose death shall", txt!"shall", .duty, .person, .nobody, 1⟩,
  ⟨R1_s1, 903, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s1, 1038, txt!"the Court may", txt!"may", .power, .court, .nobody, 1⟩,
  ⟨R1_s1, 1209, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s1, 1350, txt!"shall", txt!"shall", .duty, .nobody, .court, 1⟩,
  ⟨R1_s1, 1439, txt!"the Court by its judgment or decree shall", txt!"shall", .duty, .court, .nobody, 1⟩,
  ⟨R1_s2, 54, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 165, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 286, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 451, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 38, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s3, 146, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 223, txt!"shall", txt!"shall", .duty, .nobody, .unionTerritory, 1⟩,
  ⟨R1_s5, 235, txt!"person”, shall", txt!"shall", .duty, .person, .nobody, 1⟩,
  ⟨R1_s5, 313, txt!"shall include", txt!"shall include", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 401, txt!"shall include", txt!"shall include", .definition, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.FatalAccidentsAct1855

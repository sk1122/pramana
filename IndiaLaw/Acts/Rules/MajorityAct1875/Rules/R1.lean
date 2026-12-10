import IndiaLaw.Acts.Rules.MajorityAct1875.RuleKinds

namespace IndiaLaw.Acts.Rules.MajorityAct1875
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the *** Majority Act, 1875. 5 6 Local extent.— It extends to the whole of India except the State of Jammu and Kashmir; Commencement and operation.—and it shall come into force and have effect only on the expiration of three months from the passing thereof."
def R1_s2 : T := txt!"Nothing herein contained shall affect:— (a) the capacity of any persons to act in the following matters (namely),—marriage, dower, divorce and adoption; (b) the religion or religious rites and usages of any class of citizens of India; or (c) the capacity of any person who before this Act comes into force has attained majority under the law applicable to him."
def R1_s3 : T := txt!"(1) Every person domiciled in India shall attain the age of majority on his completing the age of eighteen years and not before. (2) In computing the age of any person, the day on which he was born is to be included as a whole day and he shall be deemed to have attained majority at the beginning of the eighteenth anniversary of that day. the Union territory of Lakshadweep by Reg. 8 of 1965, s. 3 and Schedule. This Act has been extended to Pondicherry by Act 26 of 1968, subject to the following modification: section 1 at the end, insert:— “Provided that nothing contained in this Act shall apply to the Renoncants of the Union territory of Pondicherry.”. the age of majority that now exists” (w.e.f. 16-12-1999). 4. The word “Indian” omitted by s. 3, ibid (w.e.f. 16-12-1999)."

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .state, 1⟩,
  ⟨R1_s1, 181, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 25, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 4, txt!"Every person domiciled in India shall", txt!"shall", .duty, .person, .nobody, 1⟩,
  ⟨R1_s3, 157, txt!"any person, the day on which he was born is to be included as a whole day and he shall be deemed", txt!"shall be deemed", .definition, .person, .unionTerritory, 1⟩,
  ⟨R1_s3, 593, txt!"shall", txt!"shall", .duty, .nobody, .unionTerritory, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.MajorityAct1875

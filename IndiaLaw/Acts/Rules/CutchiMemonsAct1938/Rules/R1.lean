import IndiaLaw.Acts.Rules.CutchiMemonsAct1938.RuleKinds

namespace IndiaLaw.Acts.Rules.CutchiMemonsAct1938
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Cutchi Memons Act, 1938. (2) It shall come into force on the 1st day of November, 1938."
def R1_s2 : T := txt!"Subject to the provisions of section 3, all Cutchi Memons shall, in matters of succession and inheritance, be governed by the Muhammadan Law."
def R1_s3 : T := txt!"Nothing in this Act shall affect any right or liability acquired or incurred before its commencement, or any legal proceeding or remedy in respect of any such right or liability; and any such legal proceeding or remedy may be continued or enforced as if this Act had not been passed."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s1, 63, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 58, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 0, txt!"Nothing in this Act shall", txt!"Nothing in this Act shall", .saving, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 219, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.CutchiMemonsAct1938

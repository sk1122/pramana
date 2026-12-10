import IndiaLaw.Acts.Rules.CharteredAccountantsAct1949.RuleKinds

namespace IndiaLaw.Acts.Rules.CharteredAccountantsAct1949
open IndiaLaw.Txt

def R2_s30E : T := txt!"The Chairperson, Presiding Officer, members and other officers and employees of the Authority, Disciplinary Committee, Tribunal, Board, Board of Discipline or the Disciplinary Directorate shall be deemed to be public servants within the meaning of section 21 of the Indian Penal Code (45 of 1860)."
def R2_s31 : T := txt!"Any reference to a chartered accountant or a registered accountant or a certified or qualified auditor in any other law or in any document whatsoever shall be construed as a reference to a chartered accountant in practice within the meaning of this Act."
def R2_s32 : T := txt!"Nothing contained in this Act shall affect the right of any person who, at the commencement of this Act, is entitled to engage himself in the practice of accountancy in any Part B State under any law in force in that State, to continue to engage himself in the practice of accountancy in that State after the commencement of this Act."

def rulesR2 : List Rule := [
  ⟨R2_s30E, 188, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩,
  ⟨R2_s31, 150, txt!"shall be construed", txt!"shall be construed", .definition, .nobody, .nobody, 1⟩,
  ⟨R2_s32, 30, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩]

theorem rulesR2_ok : rulesR2.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.CharteredAccountantsAct1949

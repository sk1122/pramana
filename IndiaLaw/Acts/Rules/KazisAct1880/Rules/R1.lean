import IndiaLaw.Acts.Rules.KazisAct1880.RuleKinds

namespace IndiaLaw.Acts.Rules.KazisAct1880
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the Kazi’s Act, 1880; * * * * * Local extent.—It extends, in the first instance, only to the territories administered by the Governor of Fort Saint George in Council. But the Government of any other State may, from time to time, by notification in the Official Gazette, extend it to the whole or any part of the territories under its administration."
def R1_s2 : T := txt!"Wherever it appears to the State Government that any considerable number of the Muhammadans resident in any local area desire that one or more Ka’zi’s should be appointed for such local area, the State Government may, if it thinks fit, after consulting the principal Muhammadan residents of such local area, select one or more fit persons and appoint him or them to be Kazi’s for such local area. If any question arises whether any person has been rightly appointed Kazi’ under this section, the decision thereof by the State Government shall be conclusive. The State Government may, if it thinks fit, suspend or remove any Kazi’ appointed under this section who is guilty of any misconduct in the execution of his office, or who is for a continuous period of six months absent from the local area for which he is appointed, or leaves such local area for the purpose of residing elsewhere, or is declared an insolvent, or desires to be discharged from the office, or who refuses or becomes in the opinion of the State Government unfit, or personally incapable, to discharge the duties of the office. 1. The Act has been extended to the Union territory of Lakshadweep by Reg. 2 of 1970, s. 2 and the Schedule (w.e.f. 15-10-1970) and to the Union territory of Pondicherry by Act 26 of 1968, s. 3 and the Schedule. Part C State”."
def R1_s7 : T := txt!"Any Kazi’ appointed under this Act may appoint one or more persons as his Naib or Naibs to act in his place in all or any of the matters appertaining to his office throughout the whole or in any portion of the local area for which he is appointed, and may suspend or remove any naib so appointed. When any Kazi’ is suspended or removed under section 2, his naib or naibs (if any) shall be deemed to be suspended or removed, as the case may be."
def R1_s8 : T := txt!"Nothing herein contained, and no appointment made hereunder, shall be deemed— (a) to confer any judicial or administrative powers on any Kazi’ or Naib Kazi’ appointed hereunder; or (b) to render the presence of a Kazi’ or Naib Kazi’ necessary at the celebration of any marriage or the performance of any rite or ceremony; or (c) to prevent any person discharging any of the functions of a Kazi’. __________"

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s1, 226, txt!"State may", txt!"may", .power, .state, .nobody, 1⟩,
  ⟨R1_s2, 196, txt!"the State Government may", txt!"may", .power, .governmentOfTheState, .person, 1⟩,
  ⟨R1_s2, 524, txt!"the State Government shall", txt!"shall", .duty, .governmentOfTheState, .nobody, 1⟩,
  ⟨R1_s2, 566, txt!"The State Government may", txt!"may", .power, .governmentOfTheState, .nobody, 1⟩,
  ⟨R1_s7, 37, txt!"may", txt!"may", .power, .nobody, .person, 1⟩,
  ⟨R1_s7, 254, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s7, 384, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s8, 61, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.KazisAct1880

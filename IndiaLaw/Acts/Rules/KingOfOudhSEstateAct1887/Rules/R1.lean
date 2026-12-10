import IndiaLaw.Acts.Rules.KingOfOudhSEstateAct1887.RuleKinds

namespace IndiaLaw.Acts.Rules.KingOfOudhSEstateAct1887
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) The Governor General in Council shall have exclusive authority to act in the administration of the property of whatever nature left by His late Majesty the King of Oudh in regard to the settlement and satisfaction of claims against the estate of His Late Majesty, and may make distribution of the remaining property or the proceeds thereof in such manner as he deems fit among the family and dependents of His late Majesty. (2) No act of the Governor General in Council in connection with the administration to or distribution of the property left by His late Majesty shall be liable to be questioned in any Court."
def R1_s2 : T := txt!"The Agent to the Governor General with His late Majesty, and all persons acting under his order, are hereby indemnified and discharged from liability in respect of all acts done by him or them since the twentieth day or September, 1887, in connection with the preservation and administration of the estate of His late Majesty, and no suit or other proceeding shall be instituted in any Court against him or them, or against the Secretary of State for India in Council, in respect of those acts or any of them."
def R1_s3 : T := txt!"This Act shall take effect notwithstanding any testamentary or other disposition which may have been made by His late Majesty, and notwithstanding any proceedings which may have been or may be instituted before any Civil Court for administering his estate or collecting the debts due to it, and any person who under any probate howsoever, has received or realised any portion of the estate of His late Majesty shall be bound to account therefor to such officer as the Governor General in Council may appoint in this behalf."

def rulesR1 : List Rule := [
  ⟨R1_s1, 4, txt!"The Governor General in Council shall", txt!"shall", .duty, .governor, .nobody, 1⟩,
  ⟨R1_s1, 272, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s1, 442, txt!"the Governor General in Council in connection with the administration to or distribution of the property left by His late Majesty shall be liable to", txt!"shall be liable to", .penalty, .governor, .court, 1⟩,
  ⟨R1_s2, 359, txt!"shall", txt!"shall", .duty, .nobody, .court, 1⟩,
  ⟨R1_s3, 9, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 295, txt!"any person who under any probate howsoever, has received or realised any portion of the estate of His late Majesty shall", txt!"shall", .duty, .person, .governor, 1⟩,
  ⟨R1_s3, 464, txt!"the Governor General in Council may", txt!"may", .power, .governor, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.KingOfOudhSEstateAct1887

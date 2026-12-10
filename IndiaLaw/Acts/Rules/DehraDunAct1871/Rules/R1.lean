import IndiaLaw.Acts.Rules.DehraDunAct1871.RuleKinds

namespace IndiaLaw.Acts.Rules.DehraDunAct1871
open IndiaLaw.Txt

def R1_s2 : T := txt!"The High Court and the 3 4 Board of Revenue of Uttar Pradesh shall exercise *** respectively, in the said district, all the powers which the said High Court or Board of Revenue are at present, respectively, authorized to exercise in any part of Agra."
def R1_s3 : T := txt!"The District Court of Saharanpur shall be *** the District Court of such district until the State Government otherwise directs ***."
def R1_s4 : T := txt!"Nothing in this Act shall apply to that portion of the Dehra Dun 7 8 district called Jaunsar Bawar ***. Acts” rep. by Act 16 of 1874. or to be invalid merely because any Regulation or Act, under or in reference to which such judgment, order or proceeding was given, passed or had, was not in force at the time of such judgment, order or proceeding was given, passed or had, was not in force at the time of such judgment, order or proceeding, or on the ground of a defect of jurisdiction in ay Court or office” rep. by Act 12 of 1891. the passing of this Act” rep. by Act 12 of 1891. 7. “Jaunsar Bawar” was one of the Scheduled Districts of the State of Uttar Pradesh, see the Scheduled Districts Act, 1874 (14 of 1874), I Schedule, Pt. IV, but has ceased to be so under the Constitution of India."

def rulesR1 : List Rule := [
  ⟨R1_s2, 61, txt!"shall", txt!"shall", .duty, .nobody, .highCourt, 1⟩,
  ⟨R1_s3, 13, txt!"Court of Saharanpur shall", txt!"shall", .duty, .court, .governmentOfTheState, 1⟩,
  ⟨R1_s4, 0, txt!"Nothing in this Act shall", txt!"Nothing in this Act shall", .saving, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.DehraDunAct1871

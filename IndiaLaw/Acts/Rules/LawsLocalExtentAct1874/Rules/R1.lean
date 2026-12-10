import IndiaLaw.Acts.Rules.LawsLocalExtentAct1874.RuleKinds

namespace IndiaLaw.Acts.Rules.LawsLocalExtentAct1874
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the Laws Local Extent Act, 1874."
def R1_s2 : T := txt!"In this Act the expression “Scheduled Districts” means the territories mentioned in the sixth schedule hereto annexed."
def R1_s8 : T := txt!"Nothing herein contained shall— (a) bar the power of the Central Government or the State Government under any law for the time being in force, to extend to any place any Act mentioned in the said first schedule; 1-7-1890, in certain partially excluded areas in the Madras Province : See Madras Regulation 6 of 1940. (b) extend any Act empowering the State Government to extend the same or any part thereof, or affect in any manner the exercise of such power; (c) affect the operation of any Act or Regulation heretofore extended to or declared to be in force in any of the Scheduled Districts; (d) revive any enactment which has been repealed either generally or with reference to some special subject; * * * * * (j) extend to any of the towns of Calcutta, Madras and Bombay any, law not now in force therein; (jj) extend to Pargana Bhadohi or Pargana Kera Mangror in the Mirzapur district, or to Pargana Kaswa Raja in the Benares district, any law not now in force therein; (k) affect the operation of any enactment not mentioned in any of the schedules hereto annexed."

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 53, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s8, 25, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.LawsLocalExtentAct1874

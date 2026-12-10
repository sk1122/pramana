import IndiaLaw.Acts.Rules.ForfeitedDepositsAct1850.RuleKinds

namespace IndiaLaw.Acts.Rules.ForfeitedDepositsAct1850
open IndiaLaw.Txt

def R1_s2 : T := txt!"Any such forfeited deposit shall be applied to defray the expenses of the sale, and the surplus shall be forfeited to Government. 1. Short title given by the amending Act 1897 (5 of 1897), s. 4 and Sch. III. The Act has been declared, by notification under the schedule Districts Act, 1874 (14 of 1874), s. 3, to be in force in the Districts of Hazaribagh, Ranchi, Palamau and Manbhum and Pargana Dhalbhum and the Kolhan in the District of Singbhum in the Chota Nagpur Division, See Gazette of India, 1881, Pt. I, p. 504. The Act has also been declared to be in force in the Sonthal Parganas by the Sonthal Parganas Settlement Regulation, 1872 (3 of 1872), s. 3 (1) and Sch. 2. The Bengal Patni Taluks Regulations, 1819. 5. The provision referred to rep. by s. 1 of the present Act."

def rulesR1 : List Rule := [
  ⟨R1_s2, 27, txt!"shall", txt!"shall", .duty, .nobody, .government, 1⟩,
  ⟨R1_s2, 96, txt!"shall", txt!"shall", .duty, .nobody, .government, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.ForfeitedDepositsAct1850

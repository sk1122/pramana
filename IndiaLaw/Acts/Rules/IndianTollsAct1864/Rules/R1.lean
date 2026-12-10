import IndiaLaw.Acts.Rules.IndianTollsAct1864.RuleKinds

namespace IndiaLaw.Acts.Rules.IndianTollsAct1864
open IndiaLaw.Txt

def R1_s2 : T := txt!"Any person entrusted with the management of the collection of tolls under Act 8 of 1851 may in his discretion compound for any period not exceeding one year with any person for a certain sum to be paid by such person for himself or for any vehicle or animal kept by him, in lieu of the rates of toll authorised to be levied under the said Act 8 of 1851."
def R1_s3 : T := txt!"The State Government may extend this Act to any place in which the said Act 8 of 1851 is in force; and the State Government of any place in which the said Act 8 of 1851 is not in force may extend the said Act 8 of 1851 and this Act to such place."

def rulesR1 : List Rule := [
  ⟨R1_s2, 0, txt!"Any person entrusted with the management of the collection of tolls under Act 8 of 1851 may", txt!"may", .power, .person, .nobody, 1⟩,
  ⟨R1_s3, 0, txt!"The State Government may", txt!"may", .power, .governmentOfTheState, .nobody, 1⟩,
  ⟨R1_s3, 103, txt!"the State Government of any place in which the said Act 8 of 1851 is not in force may", txt!"may", .power, .governmentOfTheState, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.IndianTollsAct1864

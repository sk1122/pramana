import IndiaLaw.Acts.Rules.KingOfOudhSEstateValidationAct1917.RuleKinds

namespace IndiaLaw.Acts.Rules.KingOfOudhSEstateValidationAct1917
open IndiaLaw.Txt

def R1_s1 : T := txt!"Subject to the control of the Governor General in Council, the person for the time being holding the office of Agent to the Governor General in Council for the Affairs of the late King of Oudh and for the Purposes of Act XIX of 1887, may— (a) in his own name and by his name of office dispose of any moveable and immoveable property of His late Majesty the King of Oudh in as full and effectual a manner as His Majesty could have disposed of it in his lifetime; (b) by his name of office take a conveyance of any moveable or immoveable property in which His late Majesty had a beneficial interest; and (c) by his name of office institute any suit or other proceeding in any Civil, Criminal or Revenue Court in connection with the possession of any moveable or immoveable property belonging to the estate of His late Majesty or the dispossession of any person of any such property, or the recovery of rents, debts or other moneys due to the estate, or otherwise in connection with the administration of the estate."
def R1_s2 : T := txt!"On the departure from British India, or the death, resignation or removal, of an Agent to the Governor General for the Affairs and Purposes aforesaid, the following consequences shall ensue, namely:— (a) any moveable or immoveable property vested in him as such Agent shall become vested in his successor in office, and (b) a suit or other proceeding instituted by his name of office may be continued by his successor in office in the same manner as if the departure or the death, resignation or removal had not occurred."

def rulesR1 : List Rule := [
  ⟨R1_s1, 120, txt!"the Governor General in Council for the Affairs of the late King of Oudh and for the Purposes of Act XIX of 1887, may", txt!"may", .power, .governor, .nobody, 1⟩,
  ⟨R1_s2, 90, txt!"the Governor General for the Affairs and Purposes aforesaid, the following consequences shall", txt!"shall", .duty, .governor, .nobody, 1⟩,
  ⟨R1_s2, 270, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 386, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.KingOfOudhSEstateValidationAct1917

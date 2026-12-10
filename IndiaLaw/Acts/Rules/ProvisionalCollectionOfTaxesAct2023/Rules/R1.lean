import IndiaLaw.Acts.Rules.ProvisionalCollectionOfTaxesAct2023.RuleKinds

namespace IndiaLaw.Acts.Rules.ProvisionalCollectionOfTaxesAct2023
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the Provisional Collection of Taxes Act, 2023."
def R1_s2 : T := txt!"In this Act, a “declared provision” means a provision in a Bill in respect of which a declaration has been made under section 3."
def R1_s3 : T := txt!"Where a Bill to be introduced in Parliament on behalf of the Government provides for the imposition or increase of a duty of customs or excise with or without change in tariff classification, the Central Government may cause to be inserted in the Bill a declaration that it is expedient in the public interest that any provision of the Bill relating to such imposition or increase shall have immediate effect under this Act."
def R1_s4 : T := txt!"(1) A declared provision shall have the force of law immediately on the expiry of the day on which the Bill containing it is introduced. (2) A declared provision shall cease to have the force of law under the provisions of this Act— (a) when it comes into operation as an enactment, with or without amendment; (b) when the Central Government, in pursuance of a motion passed by Parliament, directs, by notification in the Official Gazette, that it shall cease to have the force of law; or (c) if it has not already ceased to have the force of law under clause (a) or clause (b), then on the expiry of the seventy-fifth day after the day on which the Bill containing it was introduced."
def R1_s5 : T := txt!"(1) Where a declared provision comes into operation as an enactment in an amended form before the expiry of the seventy-fifth day after the day on which the Bill containing it was introduced, refunds shall be made of all duties collected which would not have been collected if the provision adopted in the enactment had been the declared provision: Provided that the rate at which refunds of any duty may be made under this sub-section shall not exceed the difference between the rate of such duty proposed in the declared provision and the rate of such duty in force when the Bill was introduced. (2) Where a declared provision ceases to have the force of law under clause (b) or clause (c) of sub-section (2) of section 4, refunds shall be made of all duties collected which would not have been collected if the declaration in respect of it had not been made."

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 40, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 192, txt!"the Central Government may", txt!"may", .power, .centralGovernment, .nobody, 1⟩,
  ⟨R1_s3, 381, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 25, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 162, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 380, txt!"Parliament, directs, by notification in the Official Gazette, that it shall", txt!"shall", .duty, .parliament, .nobody, 1⟩,
  ⟨R1_s5, 200, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 436, txt!"shall not", txt!"shall not", .prohibition, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 733, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.ProvisionalCollectionOfTaxesAct2023

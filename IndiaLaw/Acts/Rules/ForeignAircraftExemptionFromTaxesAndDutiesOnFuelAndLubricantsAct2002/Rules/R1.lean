import IndiaLaw.Acts.Rules.ForeignAircraftExemptionFromTaxesAndDutiesOnFuelAndLubricantsAct2002.RuleKinds

namespace IndiaLaw.Acts.Rules.ForeignAircraftExemptionFromTaxesAndDutiesOnFuelAndLubricantsAct2002
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Foreign Aircraft (Exemption from Taxes and Duties on Fuel and Lubricants) Act, 2002. (2) It extends to the whole of India."
def R1_s2 : T := txt!"In this Act, unless the context otherwise requires,— (a) “Agreements” means the Air Services Agreements or Air Transport Agreements entered into by India with parties to the Convention; (b) “Convention” means the Convention on International Civil Aviation opened for signatures at Chicago on the 7th December, 1944."
def R1_s3 : T := txt!"Where, in pursuance of the Convention or Agreement with any other country or countries, it is necessary to grant exemption from levy of taxes and duties on fuel and lubricants filled into receptacles forming part of any aircraft of any other country or countries under any law of a State or Union territory in India, the Central Government may, by notification in the Official Gazette, make such provisions as may be necessary for giving effect to the said Convention or Agreement and thereupon the said provision shall apply accordingly and, notwithstanding anything contrary contained in any other law, shall in such application have the force of law in India."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 76, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 213, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 317, txt!"the Central Government may", txt!"may", .power, .centralGovernment, .nobody, 1⟩,
  ⟨R1_s3, 514, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 605, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.ForeignAircraftExemptionFromTaxesAndDutiesOnFuelAndLubricantsAct2002

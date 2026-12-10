import IndiaLaw.Acts.Rules.HaryanaAndPunjabAgriculturalUniversitiesAct1970.RuleKinds

namespace IndiaLaw.Acts.Rules.HaryanaAndPunjabAgriculturalUniversitiesAct1970
open IndiaLaw.Txt

def R2_s44 : T := txt!"If any difficulty arises in giving effect to the provisions of this Act, the President may, by order, do anything, not inconsistent with such provisions, which appears to him to be necessary or expedient for the purpose of removing the difficulty: Provided that no such power shall be exercised after the expiry of the period of two years from the commencement of this Act."
def R2_s45 : T := txt!"(1) The Punjab Agricultural University Act, 1961 (Punjab Act 32 of 1961), is hereby repealed. (2) The provisions of the General Clauses Act, 1897 (10 of 1897), shall apply to the repeal of the said Act as if the said Act were a Central Act. (3) The Haryana and Punjab Agricultural Universities Ordinance, 1970 (1 of 1970), is hereby repealed. (4) Notwithstanding such repeal, anything done or any action taken under the said Ordinance shall be deemed to have been done or taken under the corresponding provisions of this Act. STATEMENT OF OBJECTS AND REASONS Article 252 (1) of the Constitution lays down that if it appears to the Legislature of two or more States, to be desirable that any of the matters with respect to which Parliament has no power to make laws for the States except as provided in articles 249 and 250 should be regulated in such States by Parliament by law, and if resolutions to that effect are passed by all the Houses of the Legislatures of these States, it shall be lawful for Parliament to pass an Act for regulating that matter accordingly, and any Act so passed shall apply to such States and to any other State by which it is adopted afterwards by resolution passed in that behalf by the House, where there are two Houses, by each of the Houses of the Legislature of that State. On 11th February, 1968 and 21st April, 1969 the Legislative Assemblies of the States of Haryana and Punjab respectively have passed resolutions in terms of article 252 of the Constitution, authorising Parliament to enact suitable legislation for the dis-solution of the Punjab Agricultural University and for the establishment of two separate Agricultural Universities one for the State of Haryana and the other for the remaining area presently covered by the Punjab Agricultural University. The Bill seeks to give effect to this object and also provides for all other matters connected therewith or incidental thereto. New Delhi JAGJIVAN RAM The 19th February, 1970"

def rulesR2 : List Rule := [
  ⟨R2_s44, 276, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R2_s45, 160, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R2_s45, 435, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩,
  ⟨R2_s45, 972, txt!"States, it shall", txt!"shall", .duty, .state, .parliament, 1⟩,
  ⟨R2_s45, 1091, txt!"shall", txt!"shall", .duty, .nobody, .state, 1⟩]

theorem rulesR2_ok : rulesR2.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.HaryanaAndPunjabAgriculturalUniversitiesAct1970

import IndiaLaw.Acts.Rules.GovernmentBuildingsAct1899.RuleKinds

namespace IndiaLaw.Acts.Rules.GovernmentBuildingsAct1899
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Government Buildings Act, 1899. (2) It extends to the whole of India except the territories which, immediately before the 1st 2*** November, 1956, were comprised in Part B States . * * * * *"
def R1_s2 : T := txt!"In this Act the expression “municipal authority” includes a municipal corporation or a body of municipal commissioners constituted by, or under the pro - visions of, any law or enactment for the time being in force."
def R1_s3 : T := txt!"Nothing contained in any law or enactment for the time being in force to regulate the erection, re-erection, construction, alteration or maintenance of buildings within the limits of any municipality shall apply to any building used or required for the public service or for any public purpose, which is the property, or in t he occupation, of the Government, or which is to be erected on land which is the property, or in the occupation, of the Government : Provided that, where the erection, re-erection, construction or material structural alteration of any such building as aforesaid (not being a building connected with *** defence, or a building the plan or construction of which ought, in the opinion of the Government concerned, to be treated as confidential or secret) is contemplated, reasonable notice of the proposed work shall be given to the municipal authority before it is commenced."
def R1_s4 : T := txt!"(1) In the case of any such building as is mentioned in the last preceding section (not being a building connected with *** defence or a building the plan or construction of which ought, in the opinion of the Government concerned, to be treated as confidential or secret), the municipal authority, or any person authorized by it in this behalf, may, with the permission of the State Government previously obtained, but not otherwise, and subject to any restrictions or conditions which may, by general or special order, be imposed by the State Government, inspect the land and building and all plans connected with its erection, re-erection, construction or material structural alteration, as the case may be, and may submit to the State Government a statement in writing of any objections or suggestions which such municipal authority may deem fit to make with reference to such erection, re -erection, construction or material structural alteration. (2) Every objection or suggestion submitted as aforesaid shall be considered by the State Government, which shall, after such investigation (if any) as it shall think advisable, pass orders 2. The word “and” rep. by Act 10 of 1914, s. 3 and the Second Schedule. 3. Sub-section (3) rep. by s. 3 and the Second Schedule, ibid. 4. The word “Imperial” rep. by the A. O. 1948. thereon, and the building referred to therein shall be erected, re -erected, constructed or altered, as the case may be, in accordance with such orders : Provided that, if the State Government overrules or disregards any such objection or suggestion as aforesaid, it shall give its reasons for so doing in writing. * * * * * _______ 1. Sub-section (3) rep. by the A.O. 1937."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .government, 1⟩,
  ⟨R1_s2, 53, txt!"includes", txt!"includes", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 200, txt!"shall", txt!"shall", .duty, .nobody, .government, 1⟩,
  ⟨R1_s3, 711, txt!"the Government concerned, to be treated as confidential or secret) is contemplated, reasonable notice of the proposed work shall", txt!"shall", .duty, .government, .nobody, 1⟩,
  ⟨R1_s4, 301, txt!"any person authorized by it in this behalf, may", txt!"may", .power, .person, .governmentOfTheState, 1⟩,
  ⟨R1_s4, 714, txt!"may", txt!"may", .power, .nobody, .governmentOfTheState, 1⟩,
  ⟨R1_s4, 1009, txt!"shall", txt!"shall", .duty, .nobody, .governmentOfTheState, 1⟩,
  ⟨R1_s4, 1032, txt!"the State Government, which shall", txt!"shall", .duty, .governmentOfTheState, .nobody, 1⟩,
  ⟨R1_s4, 1107, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 1378, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 1504, txt!"the State Government overrules or disregards any such objection or suggestion as aforesaid, it shall", txt!"shall", .duty, .governmentOfTheState, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.GovernmentBuildingsAct1899

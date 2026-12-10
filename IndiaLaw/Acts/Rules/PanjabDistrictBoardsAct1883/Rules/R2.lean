import IndiaLaw.Acts.Rules.PanjabDistrictBoardsAct1883.RuleKinds

namespace IndiaLaw.Acts.Rules.PanjabDistrictBoardsAct1883
open IndiaLaw.Txt

def R2_s73 : T := txt!"(1) The Local Government may, by notification, prescribe by what instalments and at what times any rate or tax leviable under this Act shall be, payable: Provided that every instalment of the local rate leviable under section 5 shall be payable with an instalment of the land-revenue. (2) In any local area subject to the authority of a district board the Local Government may, by notification, delegate to the board, subject to such conditions as ifs thinks fit, its powers under this section."
def R2_s74 : T := txt!"The Local Government may, by notification, remit or reduce any rate or tax imposed under this Act, or exempt any person or class of persons, or any description of property, wholly or in any part, from liability to any such rate or tax, and cancel any such remission, reduction or exemption."
def R2_s75 : T := txt!"When measurements are necessary for the assessment of the local rate or of any tax imposed under this Act, the Local Government may, by notification, direct such measurements to be made."
def R2_s76 : T := txt!"Suits for the recovery from co-sharers, tenants or others of any sum on account of any rate or tax imposed under this Act, and suits on account of illegal exaction of any such rate or tax, or for settlement of accounts connected therewith, shall, unless the Local Government otherwise directs, be cognizable by the Courts which for the time being have cognizance of suits for rent due on land."
def R2_s77 : T := txt!"All rates for the maintenance of roads, schools or the district-post, for the payment of which provision has been made in any settlement-record previous to the passing of this Act, or which have been habitually levied by Government, shall be deemed to have been and to be legally imposed, and to have been and to be legally recoverable as if they were arrears of land-revenue payable directly to Government and due on the land in respect of which they are payable. CHAPTER V A MENDMENT OF THE N ORTHERN I NDIA F ERRIES A CT , 1878. Rep. by the Repealing Act, 1938 (1 of 1938), s. 2 and the Schedule. 78. Amendment of the Northern India Ferries Act. Rep. by s. 2 and the Schedule, ibid. 79. Further amendment. Rep. by s. 2 and the Schedule, ibid. __________"

def rulesR2 : List Rule := [
  ⟨R2_s73, 14, txt!"Government may", txt!"may", .power, .government, .nobody, 1⟩,
  ⟨R2_s73, 135, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R2_s73, 228, txt!"shall", txt!"shall", .duty, .nobody, .government, 1⟩,
  ⟨R2_s73, 362, txt!"Government may", txt!"may", .power, .government, .nobody, 1⟩,
  ⟨R2_s74, 10, txt!"Government may", txt!"may", .power, .government, .person, 1⟩,
  ⟨R2_s75, 117, txt!"Government may", txt!"may", .power, .government, .nobody, 1⟩,
  ⟨R2_s76, 240, txt!"shall", txt!"shall", .duty, .nobody, .government, 1⟩,
  ⟨R2_s77, 221, txt!"Government, shall be deemed", txt!"shall be deemed", .definition, .government, .nobody, 1⟩]

theorem rulesR2_ok : rulesR2.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.PanjabDistrictBoardsAct1883

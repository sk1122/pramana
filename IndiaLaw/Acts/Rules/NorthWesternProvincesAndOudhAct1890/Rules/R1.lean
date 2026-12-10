import IndiaLaw.Acts.Rules.NorthWesternProvincesAndOudhAct1890.RuleKinds

namespace IndiaLaw.Acts.Rules.NorthWesternProvincesAndOudhAct1890
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the North-Western Provinces and Oudh Act, 1890. PART I T HE N ORTH -W ESTERN P ROVINCES"
def R1_s2 : T := txt!"This Part shall come into force on such day as the said Lieutenant- Governor may, by notification in the Official Gazette, direct. 3. and 4. Amendment of Act 19 of 1873. Rep. by the United Provinces Land-revenue Act, 1901 (U.P. Act 3 of 1901). And whereas it has been determined to annex the Jhansi Division, comprising the districts of Jhansi, Jalaun and Lalatpur, to the Allahabad Division; And whereas the said Jhansi Division is a Schedule District under the Scheduled Districts Act, 1874; (14 of 1874); And whereas it is expedient that the law in force in the same division should, on such annexation, be the same as the law in force in the temporarily-settled districts comprised in the Allahabad Division, and that the said division should cease to be a Schedule District; It is hereby enacted as follows:—"
def R1_s5 : T := txt!"(1) All enactments which shall on the day when this Part comes into force be in force in the said temporarily- settled districts and not in the said Jhansi Division shall be deemed to come into force in that Division on and from the said day. (2) Except the Jhansi Encumbered Estates Act, 1882, (16 of 1882) and the Jhansi and Morar 5 3 Act, 1886,(17 of 1886) all enactments which shall on the said day be in force in the said division and not in the said temporarily settled districts, including the Jhansi Courts Act, 1867 (18 of 1867), and Act No. 27 of 1867, shall be deemed to be repealed on and from the said day in the said division. 1. The 1st April, 1891, see North-Western Provinces and Oudh Gazette,1891, Pt. I, p. 130."
def R1_s10 : T := txt!"This Part shall come into force on such day as the Chief Commissioner of Oudh may, by notification in the Official Gazette, direct."
def R1_s11 : T := txt!"(1) On and from the day on which this Part comes into force the Board of Revenue constituted under the North-Western Provinces Land-revenue Act, 1873 (19 of 1873), shall be deemed to be also the Board of Revenue for the territories administered by the Chief Commissioner of Oudh, and shall be known and designated as the Board of Revenue of the North- Western Provinces and Oudh . (2) All references made in any enactment as amended by this Part to the Board of Revenue shall be deemed, so far as they relate to Oudh, to refer to the said Board. (3) In any enactment for the time being in force in the territories administered by the Chief Commissioner of Oudh, in which the expression “Chief Revenue-authority” or “Chief Controlling Revenue-authority” is used, the expression shall, subject to the provisions of any enactment passed after the said day , be construed, so far as the said territories are concerned, as referring to the Board of Revenue of the North-Western Provinces and Oudh ."
def R1_s54 : T := txt!"All appeals pending when this Part comes into force from decrees or orders passed under the same Act shall be disposed of as if this Act had not been passed: Provided that the State Government may, by order, transfer to the District Judge any appeals then pending before the Commissioner or Collector in cases in which the appeal will, under the Oudh Rent Act, 1886, (22 of 1886) as amended by this Part, lie to the District Judge."
def R1_s62 : T := txt!"This part shall come into force on such day as the Lieutenant Governor of the North-Western Provinces and Chief Commissioner of Oudh may, by notification in the Official Gazette, direct."
def R1_s63 : T := txt!"(1) Notwithstanding anything *** in section 128 of the Oudh Rent Act, 1886 (22 of 1886), the Board of Revenue of the North-Western Provinces and Oudh shall, for the disposal of cases under those Acts, sit in such place or places in the North-Western 5 6 Provinces or Oudh as the State Government may, by notification in the Official Gazette, appoint in respect to cases under either of those Acts. (2) For the disposal of cases other than those referred to in sub-section (1) the said Board may, subject to the orders of the State Government, sit in any place in the North-Western Provinces or Oudh that the Board thinks fit. 1. That is, the 1st January, 1891. 3. 1st January, 1891, see the North-Western Provinces and Oudh Gazette, 1890, Pt. I, p. 661. Act, 1881, or” were rep. by the Agra Tenancy Act, 1901 (U.P. 2 of 1901). see U.P. Local Rules and Orders. 64. Amendment of section 4, Act 19 of 1873. Rep. by the United Provinces Land-revenue Act, 1901 (U.P. Act 3 of 1901)."

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 10, txt!"shall", txt!"shall", .duty, .nobody, .governor, 1⟩,
  ⟨R1_s5, 25, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 165, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 381, txt!"shall", txt!"shall", .duty, .nobody, .court, 1⟩,
  ⟨R1_s5, 563, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s10, 10, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s10, 78, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s11, 164, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s11, 284, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s11, 470, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s11, 785, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s54, 101, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s62, 10, txt!"shall", txt!"shall", .duty, .nobody, .lieutenantGovernor, 1⟩,
  ⟨R1_s62, 47, txt!"the Lieutenant Governor of the North-Western Provinces and Chief Commissioner of Oudh may", txt!"may", .power, .lieutenantGovernor, .nobody, 1⟩,
  ⟨R1_s63, 150, txt!"shall", txt!"shall", .duty, .nobody, .governmentOfTheState, 1⟩,
  ⟨R1_s63, 491, txt!"may", txt!"may", .power, .nobody, .governmentOfTheState, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.NorthWesternProvincesAndOudhAct1890

import IndiaLaw.Acts.Rules.DekkhanAgriculturistsReliefAct1879.RuleKinds

namespace IndiaLaw.Acts.Rules.DekkhanAgriculturistsReliefAct1879
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be cited as the Dekkhan Agriculturists' Relief Act, 1879: and Commencement.—it shall come into force on the first day of November, 1879. 2 3 Local extent.— This section and sections 11, 56, 60 and 62 extend to the whole of India except the territories which, immediately before the 1st November, 1956, were comprised in Part B States. The rest of this Act extends only to the districts of Poona, Satara, Sholapur and Ahmednagar but may, from time to time, be extended wholly or in part by the State 7 8 Government *** to any other district or districts in the territories which, immediately before the 1st November, 1956, were comprised in the State of Bombay, or to any part or parts of any other such district or districts. * * *"
def R1_s3 : T := txt!"see s. 1(1) of the Dekkhan Agriculturists' Relief Act, 1882 (22 of 1882). The Acts of 1879 to 1882 and Act 23 of 1886 may be cited collectively as the Dekkhan Agriculturists' Relief Acts, 1879 to 1886—see s. 1(1) of the Dekkhan Agriculturists' Relief Act, 1886 (23 of 1886). The Acts of 1879 to 1886 and Act 6 of 1895 may be cited collectively as the Dekkhan Agriculturists' Relief Acts, 1879 to 1895—see s. 1(1) of the Dekkhan Agriculturists' Relief Act, 1895 (6 of 1895). The Acts of 1879 to 1895 and Bom. Act 1 of 1902 may be cited collectively as the Dekkhan Agriculturists' Relief Acts, 1876 to 1902—see s. 1(1) of the Dekkhan Agriculturists' Relief Act, 1902 (Bom. 1 of 1902)."
def R1_s11 : T := txt!"Every suit of the description mentioned in Section 3, clause (w) , may, if the defendant, or, when there are several defendants, one only of such defendants, is an agriculturist, be instituted and tried in a Court within the local limits of whose jurisdiction such defendant resides, and not elsewhere. 1. Reproduced below:— “(w) suits for the recovery of money alleged to be due to the plaintiff— on account of money lent or advanced to, or paid for, the defendant, or as the price of goods sold, or on an account stated between the plaintiff and defendant, or on a written or unwritten engagement for the payment of money not hereinbefore provided for;”. Every such suit in which there are several defendants who are agriculturists may be instituted and tried in a Court within the local limits of whose jurisdiction any one of such defendants resides, and not elsewhere. Nothing herein contained shall affect sections 22 to 25 (both inclusive) of the Code of Civil Procedure. * * *"
def R1_s56 : T := txt!"No instrument which purports to create, modify, transfer, evidence or extinguish an obligation for the payment of money or a charge upon any property, or to be a conveyance or lease, and which is executed after this Act comes into force by an agriculturist residing in any local area for which a Village-registrar has been appointed, shall be admitted in evidence for any purpose by any person having by law or consent of parties authority to receive evidence, or shall be acted upon by any such person or by any public officer, unless such instrument is written by, or under the superintendence of, and is attested by, a Village-registrar: Provided that nothing herein contained shall prevent the admission of any instrument in evidence in any criminal proceeding, or apply to any instrument which is executed by an agriculturist merely as a surety, or to any instrument required by Section 17 of the Indian Registration Act, 1877 (3 of 1877), to be registered under that Act. * * *"
def R1_s60 : T := txt!"Every instrument executed and registered in accordance with the foregoing provisions shall be deemed to have been duly registered under the provisions of the Indian Registration Act, 1877 (3 of 1877); and no instrument which ought to have been executed before a Village-registrar but has been otherwise executed shall be registered by any officer acting under the said Act, or in any public office, or shall be authenticated by any public officer. * * *"
def R1_s62 : T := txt!"Nothing in this Act shall be deemed to require any instrument, to which the Government or any officer of the Government in his official capacity is a party, to be executed before a Village-registrar . * * * ———"

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s1, 94, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s1, 344, txt!"States. The rest of this Act extends only to the districts of Poona, Satara, Sholapur and Ahmednagar but may", txt!"may", .power, .state, .government, 1⟩,
  ⟨R1_s3, 118, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 320, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 526, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s11, 67, txt!"may", txt!"may", .power, .nobody, .court, 1⟩,
  ⟨R1_s11, 907, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s56, 334, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s56, 464, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s56, 680, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s60, 85, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s60, 312, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s60, 402, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s62, 0, txt!"Nothing in this Act shall", txt!"Nothing in this Act shall", .saving, .nobody, .government, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.DekkhanAgriculturistsReliefAct1879

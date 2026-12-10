import IndiaLaw.Acts.Rules.MuslimPersonalLawShariatApplicationAct1937.RuleKinds

namespace IndiaLaw.Acts.Rules.MuslimPersonalLawShariatApplicationAct1937
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Muslim Personal Law (Shariat) Application Act, 1937. 2 3 4 5 (2) It extends to the whole of India ***. ***"
def R1_s2 : T := txt!"Notwithstanding any custom or usage to the contrary, in all questions (save questions relating to agricultural land) regarding intestate succession, special property of females, including personal properly inherited or obtained under contract or gift or any other provision of Personal Law. marriage, dissolution of marriage, including talaq, ila, zihar, lian, khula and mubaraat, maintenance, dower, guardianship, gifts, trusts and trust properties, and wakfs (other than charities and charitable institutions and charitable and religious endowments) the rule of decision in cases where the parties are Muslims shall be the Muslim Personal Law (Shariat). STATE AMENDMENTS Kerala. Substitution of a new section for section 2, Central Act 26 of 1937.—For section 2 of the said Act, the following section shall be substituted, namely:— “2. Application of personal law to Muslims.—Notwithstanding any custom or usage to the contrary, in all questions regarding intestate succession, special property of females including personal property inherited or obtained under contract or gift or any other provision of personal laws, marriage, dissolution of marriage, including talaq, ila, zihar, lian, khula and mubaraat, maintenance, dower, guardianship, gifts, trusts and trust properties and wakfs (other than charities and charitable institutions and charitable and religious endowments), the rules of decision in cases where the parties are Muslims, shall be the Muslim Personal Law (Shariat).” Vide kerala Act 42 of 1963, s. 3. 1956, were comprised in Part B States” (w.e.f. 1-2-1960). 2019). Ordinances) Order, 1948. 5. its application to Pondicherry. section 1, after sub-section (2), the following shall be inserted— “Provided that nothing contained in this act shall apply to the Renoncants of the Union territory of Pondicherry.”—(Vide Act 26 of 1968.) The Act has been extended to Dadra and Nagar Haveli by Reg. 6 of 1963, s. 2 and Sch. I and to the whole of the Union territory of Lakshadweep by Reg. 8 of 1965, s. 3 and Sch."
def R1_s3 : T := txt!"(1) Any person who satisfies the prescribed authority— (a) that he is a Muslim, and (b) that he is competent to contract within the meaning of section 11 of the Indian Contract Act, 1872 (9 of 1872), and (c) that he is a resident of the territories to which this Act extends, may by declaration in the prescribed form and filed before the prescribed authority declare that he desires to obtain the benefit of the provisions of this section, and thereafter the provisions of section 2 shall apply to the declarant and all his minor children and their descendants as if in addition to the matters enumerated therein adoption, wills and legacies were also specified. (2) Where the prescribed authority refuses to accept a declaration under sub-section (1), the person desiring to make the same may appeal to such office as the State Government may, by general or special order, appoint in this behalf, and such officer may, if he is satisfied that the appellant is entitled to make the declaration, order the prescribed authority to accept the same."
def R1_s4 : T := txt!"(1) The State Government may make rules to carry into effect the purposes of this Act. (2) In particular and without prejudice to the generality of the foregoing powers, such rules may provide for all or any of the following matters, namely:— (a) for prescribing the authority before whom and the form in which declaration under this Act shall be made; (b) for prescribing the fees to be paid for the filing of declarations and for the attendance at private residences of any person in the discharge of his duties under this Act; and for prescribing the times at which such fees shall be payable and the manner in which they shall be levied. (3) Rules made under the provisions of this section shall be published, in the Official Gazette and shall thereupon have effect as if enacted in this Act. (4) Every rule made by the State Government under this Act shall be laid, as soon as it is made, before the State Legislature."
def R1_s6 : T := txt!"The under mentioned provisions of the Acts and Regulations mentioned below shall be repealed in so far as they are inconsistent with the provisions of this Act, namely:— (1) Section 26 of the Bombay Regulation IV of 1827; (2) Section 16 of the Madras Civil Courts Act, 1873 (3 of 1873); * * * * * (4) Section 3 of the Oudh Laws Act, 1876 (18 of 1876); 5. Entry (3) omitted by s. 3, ibid. (w.e.f. 7-4-1943). (5) Section 5 of the Punjab Laws Act, 1872 (4 of 1872); (6) Section 5 of the Central Provinces Laws Act, 1875 (20 of 1875); and (7) Section 4 of the Ajmere Laws Regulation, 1877 (3 of 1877). ———————"

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 612, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 805, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 1453, txt!"shall", txt!"shall", .duty, .nobody, .state, 1⟩,
  ⟨R1_s2, 1565, txt!"States” (w.e.f. 1-2-1960). 2019). Ordinances) Order, 1948. 5. its application to Pondicherry. section 1, after sub-section (2), the following shall", txt!"shall", .duty, .state, .unionTerritory, 1⟩,
  ⟨R1_s2, 1777, txt!"shall", txt!"shall", .duty, .nobody, .unionTerritory, 1⟩,
  ⟨R1_s3, 278, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 486, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 756, txt!"the person desiring to make the same may", txt!"may", .power, .person, .governmentOfTheState, 1⟩,
  ⟨R1_s3, 918, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 4, txt!"The State Government may", txt!"may", .power, .governmentOfTheState, .nobody, 1⟩,
  ⟨R1_s4, 181, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 340, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 581, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 627, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 696, txt!"shall", txt!"shall", .duty, .nobody, .governmentOfTheState, 1⟩,
  ⟨R1_s4, 744, txt!"shall", txt!"shall", .duty, .nobody, .governmentOfTheState, 1⟩,
  ⟨R1_s4, 822, txt!"the State Government under this Act shall", txt!"shall", .duty, .governmentOfTheState, .state, 1⟩,
  ⟨R1_s6, 75, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.MuslimPersonalLawShariatApplicationAct1937

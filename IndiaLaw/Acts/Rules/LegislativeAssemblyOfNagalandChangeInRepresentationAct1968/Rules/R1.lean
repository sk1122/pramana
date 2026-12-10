import IndiaLaw.Acts.Rules.LegislativeAssemblyOfNagalandChangeInRepresentationAct1968.RuleKinds

namespace IndiaLaw.Acts.Rules.LegislativeAssemblyOfNagalandChangeInRepresentationAct1968
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the Legislative Assembly of Nagaland (Change in Representation) Act, 1968."
def R1_s2 : T := txt!"For the period referred to in clause (2) of article 371A of the Constitution, the total number of seats allotted to the Legislative Assembly of Nagaland shall be increased from forty-six to fifty-two, of which— (a) the seats allotted to the Tuensang district shall be increased from six to twelve and shall be filled by persons chosen by the members of the regional council, referred to in that article, from amongst themselves in such manner as the Governor of Nagaland, after consulting that council may, by notification in the Official Gazette, specify, and (b) the remaining forty seats shall be filled by persons chosen by direct elections from assembly constituencies in the rest of the State of Nagaland."
def R1_s5 : T := txt!"Nothing in this Act shall affect any representation in the present Legislative Assembly of Nagaland until its dissolution. STATEMENT OF OBJECTS AND REASONS In clause (2) of article 371A of the Constitution, special provisions have been made for the administration of Tuensang district of Naga-land being carried on by the Governor for a period of ten years, from the date of the formation of the State of Nagaland or for such further period as the Governor may, on the recommendation of the Regional Council, by public notification specify in this behalf. 2. Under section 11 (1) of the State of Nagaland Act, 1962, the total number of seats to be filled by persons chosen by direct election in the Legislative Assembly of Nagaland shall be 60, but for the period referred to in article 371A (2), the total number of seats in the Legislative Assembly of Nagaland shall be 46 of which 6 seats shall be allocated to the Tuensang district to be filled by persons chosen by the members of the Regional Council from amongst them-selves and the remaining 40 seats shall be filled by persons chosen by direct election from Assembly constituencies in the rest of the State of Nagaland. 3. Since the total number of seats in the Legislative Assembly of Nagaland has been fixed at 60 and since the State of Nagaland, other than the Tuensang district, has been allocated 40 Assembly seats, the share of Tuensang district should, on the basis of its population be 20 against which they are allocated, for the duration of the period referred. to above only 6 seats. It has been felt that this representation of tuensang district in the Legislative Assembly of Nagaland, during the period aforesaid, is indequate even considering that special arrangements have been made for the administration of that district for this period and that as provided in clause (2) (c) of article 371A, no Act of the Legislature of Nagaland can automatically apply to that district. Accordingly, the legislative Assembly of Nagaland has, on the recommendation of the Regional Council of Tuensang district, passed a resolution recommending that the allocation of seats to Tuensang district in the State Assembly be increased for the period aforesaid from 6 to 12 and all these may continue to be fined by persons chosen by members of the Regional Council from amongst themselves. 4. The Bill seeks to achieve the above object. N EW D ELHI ; SURENDRA PAL SINGH The 26th November, 1968."

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .legislativeAssembly, 1⟩,
  ⟨R1_s2, 116, txt!"the Legislative Assembly of Nagaland shall", txt!"shall", .duty, .legislativeAssembly, .nobody, 1⟩,
  ⟨R1_s2, 261, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s2, 303, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s2, 593, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s5, 0, txt!"Nothing in this Act shall", txt!"Nothing in this Act shall", .saving, .nobody, .legislativeAssembly, 1⟩,
  ⟨R1_s5, 695, txt!"the Legislative Assembly of Nagaland shall", txt!"shall", .duty, .legislativeAssembly, .nobody, 1⟩,
  ⟨R1_s5, 826, txt!"the Legislative Assembly of Nagaland shall", txt!"shall", .duty, .legislativeAssembly, .person, 1⟩,
  ⟨R1_s5, 892, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s5, 1058, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s5, 2158, txt!"the State Assembly be increased for the period aforesaid from 6 to 12 and all these may", txt!"may", .power, .state, .person, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.LegislativeAssemblyOfNagalandChangeInRepresentationAct1968

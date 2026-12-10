import IndiaLaw.Acts.Rules.ParliamentaryProceedingsProtectionOfPublicationAct1977.RuleKinds

namespace IndiaLaw.Acts.Rules.ParliamentaryProceedingsProtectionOfPublicationAct1977
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Parliamentary Proceedings (Protection of Publication) Act, 1977. (2) It extends to the whole of India *except the State of Jammu and Kashmir. (3) It shall be deemed to have come into force on the 25th day of March, 1977."
def R1_s2 : T := txt!"In this Act, “newspaper” means any printed periodical work containing public news or comments on public news, and includes a news agency supplying material for publication in a newspaper."
def R1_s3 : T := txt!"(1) Save as otherwise provided in sub-section (2), no person shall be liable to any proceedings, civil or criminal, in any court in respect of the publication in a newspaper of a substantially true report of any proceedings of either House of Parliament, unless the publication is proved to have been made with malice. (2) Nothing in sub-section (1) shall be construed as protecting the publication of any matter, the publication of which is not for the public good."
def R1_s4 : T := txt!"This Act shall apply in relation to reports or matters broadcast by means of wireless telegraphy as part of any programme or service provided by means of a broadcasting station situate within the territories to which this Act extends as it applies in relation to reports or matters published in a newspaper. *. Vide Notification No. S.O. 3912 (E), dated 30th October, 2019, this Act is made applicable to the Union territory of Jammu and Kashmir and the Union territory of Ladakh. STATEMENT OF OBJECTS AND REASONS The basis of a democratic Government is the opinion of the people. It is, therefore, of paramount importance that proceedings in Parliament shall be communicated to the public. For this purpose, newspapers and other mass publicity media should be afforded the privilege of publishing substantially true reports of proceedings in Parliament without being exposed to any civil or criminal action. The press and other publicity media were deprived of this privilege during the Emergency when the Parliamentary Proceedings (Protection of Publication) Act 1956, was repealed. It is now proposed to restore this privilege. Hence this Bill. 2. The provisions of the Bill are on the same lines as the provisions of the Parliamentary Proceedings (Protection of Publication) Act, 1956. N EW D ELHI; L. K. ADVANI. The 31st March, 1977."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .state, 1⟩,
  ⟨R1_s1, 141, txt!"the State of Jammu and Kashmir. (3) It shall be deemed", txt!"shall be deemed", .definition, .state, .nobody, 1⟩,
  ⟨R1_s2, 29, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 54, txt!"person shall be liable to", txt!"shall be liable to", .penalty, .person, .court, 1⟩,
  ⟨R1_s3, 243, txt!"Parliament, unless the publication is proved to have been made with malice. (2) Nothing in sub-section (1) shall be construed", txt!"shall be construed", .definition, .parliament, .nobody, 1⟩,
  ⟨R1_s4, 9, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 643, txt!"Parliament shall", txt!"shall", .duty, .parliament, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.ParliamentaryProceedingsProtectionOfPublicationAct1977

import IndiaLaw.Acts.Rules.KhaddarProtectionOfNameAct1950.RuleKinds

namespace IndiaLaw.Acts.Rules.KhaddarProtectionOfNameAct1950
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Khaddar (Protection of Name) Act, 1950. (2) It extends to the whole of India except the State of Jammu and Kashmir*."
def R1_s2 : T := txt!"The words “Khaddar” and “Khadi”, whether in Hindi or in any other Indian language or in English, when applied to any woven material, shall be deemed to be a trade description within the meaning of the Indian Merchandise Marks Act, 1889 (4 of 1889), indicating that such material is cloth woven on handlooms in India from cotton, silk or woolen yarn hand-spun in India or from a mixture of any two or all of such yarns. 3. Repealed. Rep. by the Repealing and Amending Act, 1957 (36 of 1957), s. 2 and First Sch. _________ STATEMENT OF OBJECTS AND REASONS The Khaddar (Name Protection) Act, 1934, was enacted to prevent the improper use of the words \"Khaddar\" and \"Khadi\", but its provisions were not effective to prevent the sale of spurious Khadi as genuine Khadi. The Act also did not cover genuine silk and woollen Khadi fabrics. 2. The object of the present Bill is to enlarge the existing definitions of \"Khaddar\" and \"Khadi\" to cover silk and woollen fabrics, incidentally extending the Act to the whole of India except Jammu and Kashmir. It is intended to follow up this law by laws passed by the Legislatures of the States providing for the licensing of dealers in Khaddar and Khadi and the prohibition of the sale of such materials, except by licensed dealers or by dealers holding certificates from the All-India Spinners' Association. N EW D ELHI ; N. V. GADGIL. Dated the 11th April, 1950."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .state, 1⟩,
  ⟨R1_s2, 141, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.KhaddarProtectionOfNameAct1950

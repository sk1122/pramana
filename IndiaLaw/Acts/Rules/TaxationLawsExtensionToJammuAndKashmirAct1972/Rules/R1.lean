import IndiaLaw.Acts.Rules.TaxationLawsExtensionToJammuAndKashmirAct1972.RuleKinds

namespace IndiaLaw.Acts.Rules.TaxationLawsExtensionToJammuAndKashmirAct1972
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called The Taxation Laws (Extension to Jammu and Kashmir) Act, 1972. (2) It shall come into force on the 1st day of July, 1972."
def R1_s2 : T := txt!"(1) The provisions of Chapter VII of the Finance (No. 2) Act, 1971 (32 of 1971), and all rules made and notifications issued by the Central Government, and all regulations made by the Central Board of Excise and Customs, thereunder shall extend to, and come into force in, the State of Jammu and Kashmir. (2) The Tax on Postal Articles Act, 1971 (47 of 1971), and the Inland Air Travel Tax Act, 1971 (48 of 1971), and all rules made and notifications issued by the Central Government thereunder shall extend to, and come into force in, the State of Jammu and Kashmir. * * * * *"
def R1_s3 : T := txt!"The reference to the Code of Criminal Procedure, 1898 (5 of 1898), in Chapter VII of the Finance (No. 2) Act, 1971 (32 of 1971), and in section 8 of the Inland Air Travel Tax Act, 1971 (48 of 1971), shall, in relation to the State of Jammu and Kashmir, be construed as a reference to the corresponding law in force in that State."
def R1_s4 : T := txt!"If, in or in relation to the State of Jammu and Kashmir, any difficulty arises in giving effect to the provisions of Chapter VII of the Finance (No. 2) Act, 1971 (32 of 1971), or of the Tax on Postal Articles Act, 1971 (47 of 1971), or of the Inland Air Travel Tax Act, 1971 (48 of 1971), now extended to the State of Jammu and Kashmir, the Central Government may, as occasion may require, by order notified in the Official Gazette, make such provisions or give such directions, not inconsistent with the provisions of that Chapter or Act, as appear to it to be necessary for the removal of the difficulty: Provided that no such order shall be made under this section after the expiration of two years from the commencement of this Act. 1. Ss. (3) rep. by the Repealing and Amending Act, 1978 (38 of 1978), s. 2 and Sch. I (w.e.f. 26-11-1978). THE SCHEDULE. Rep. by the Repealing and Amending Act, 1978 (38 of 1978), s. 2 and the First Schedule (w.e.f. 26-11-1978). STATEMENT OF OBJECTS AND REASONS With a view to mobilising additional resources, a tax called the foreign travel tax was levied under Chapter VII of the Finance (No. 2) Act, 1971, in respect of every international journey by a passenger, where the fare for such journey is paid or is payable in Indian currency. Similarly, for meeting the expenditure for relief of Bangla Desh refugees, the Tax on Postal Articles Act, 1971, and the Inland Air Travel Tax Act, 1971, provided respectively for the levy of tax on certain postal articles transmitted by post and on fares paid by passengers for inland air journeys. 2. The subject matter of the aforesaid Chapter and Acts is relatable the residuary entry, namely, entry 97 of List I in the Seventh Schedule to the Constitution. Under that entry as it stood at the time of enactment of the aforesaid Chapter and Acts, Parliament had no power to extend the said Chapter and Acts to the State of Jammu and Kashmir. 3. Under article 370 of the Constitution, entry 97 in List I has since been applied to the State of Jammu and Kashmir with necessary modifications. The Bill accordingly seeks to extend the aforesaid Chapter and Acts to that State with effect from the 1st July, 1972. N EW D ELHI ; K. R. GANESH. The 17th May, 1972."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s1, 96, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 232, txt!"shall", txt!"shall", .duty, .nobody, .state, 1⟩,
  ⟨R1_s2, 461, txt!"the Central Government thereunder shall", txt!"shall", .duty, .centralGovernment, .state, 1⟩,
  ⟨R1_s3, 199, txt!"shall", txt!"shall", .duty, .nobody, .state, 1⟩,
  ⟨R1_s4, 337, txt!"the Central Government may", txt!"may", .power, .centralGovernment, .nobody, 1⟩,
  ⟨R1_s4, 635, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.TaxationLawsExtensionToJammuAndKashmirAct1972

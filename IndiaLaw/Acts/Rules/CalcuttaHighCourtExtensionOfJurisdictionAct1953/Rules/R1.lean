import IndiaLaw.Acts.Rules.CalcuttaHighCourtExtensionOfJurisdictionAct1953.RuleKinds

namespace IndiaLaw.Acts.Rules.CalcuttaHighCourtExtensionOfJurisdictionAct1953
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the Calcutta High Court (Extension of Jurisdiction) Act, 1953."
def R1_s2 : T := txt!"The jurisdiction of the High Court at Calcutta shall extend to Chandernagore and Andaman and Nicobar Islands and shall, as from the 2nd day of May, 1950, be deemed to have extended to Chandernagore, and the said High Court shall, for all purposes be deemed to be the High Court for Chandernagore and the Andaman and Nicobar Islands."
def R1_s3 : T := txt!"Any order made— (i) by the highest Court of appeal in relation to Chandernagore before the 2nd day of May, 1950, or in any proceeding pending before that Court on that day; or (ii) by the Chief Commissioner of the Andaman and Nicobar Islands before the commencement of this Act in the discharge of his functions as the High Court for those Islands, shall for all purposes have effect, not only as an order of that Court, or as the case may be, of the Chief Commissioner, but also as if it were an order made by the High Court at Calcutta."
def R1_s4 : T := txt!"Subject to the provisions of any law for the time being in force, the High Court at Calcutta may make rules to carry out the purposes of this Act and for the purpose of effectively exercising its jurisdiction in or in relation to Chandernagore and the Andaman and Nicobar Islands. _____ STATEMENT OF OBJECTS AND REASONS The Bill seeks to extend the jurisdiction of the Calcutta High Court to (i) Chandernagore and (ii) the Andaman and Nicobar Islands. 2. In the case of Chandernagore, the Calcutta High Court has been the High Court for purposes of certain laws which were extended to the area after its de facto transfer to India by an Order made Central Government under the Foreign Jurisdiction Act, 1947. Now that de jure transfer of the area to has been effected, it is considered that the jurisdiction of that High Court should extend to that area for all purposes by an Act of Parliament as contemplated in article 230 of the Constitution. 3. In relation to the Andaman and Nicobar Islands, also the Calcutta High Court is the High Cour the purposes of a limited number of laws including the Codes of Civil and Criminal Procedure. The Bill designed to confer on the High Court jurisdiction for all purposes. N EW D ELHI : KAILAS NATH KATJU. The September, 1952."

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .highCourt, 1⟩,
  ⟨R1_s2, 20, txt!"the High Court at Calcutta shall", txt!"shall", .duty, .highCourt, .nobody, 1⟩,
  ⟨R1_s2, 113, txt!"shall", txt!"shall", .duty, .nobody, .highCourt, 1⟩,
  ⟨R1_s2, 212, txt!"High Court shall", txt!"shall", .duty, .highCourt, .nobody, 1⟩,
  ⟨R1_s3, 317, txt!"the High Court for those Islands, shall", txt!"shall", .duty, .highCourt, .court, 1⟩,
  ⟨R1_s4, 66, txt!"the High Court at Calcutta may", txt!"may", .power, .highCourt, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.CalcuttaHighCourtExtensionOfJurisdictionAct1953

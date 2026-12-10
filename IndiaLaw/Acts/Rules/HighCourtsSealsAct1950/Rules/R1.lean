import IndiaLaw.Acts.Rules.HighCourtsSealsAct1950.RuleKinds

namespace IndiaLaw.Acts.Rules.HighCourtsSealsAct1950
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the High Courts (Seals) Act, 1950."
def R1_s2 : T := txt!"(1) Every High Court in a State shall have and use, as occasion may arise, a seal bearing a device and impression of the Asoka capital within an exergue or label surrounding the same, with the following inscriptions at convenient places, namely, “THE SEAL OF THE HIGH COURT AT (or OF) ..............”, followed by the name of the seal of the High Court or the name of the State, as the case may be, and “Satyameva Jayate” in Devanagari script. (2) Every Court of the Judicial Commissioner for a Union territory shall have and use, as occasion may arise, a seal similar to the seal of a High Court in a * * * State, but with the first inscription reading “THE SEAL OF THE JUDICIAL COMMISSIONER'S COURT FOR .......................” followed by the name of the Union territory. (3) The provisions of this shall supersede any provision contrary thereto or inconsistent therewith contained in any Letters Patent, Order, direction or other law relating to the use of seals by High Courts. 3. Repeal of Ordinance 13 of 1950. Rep. by the Repealing and Amending Act, 1957 (36 of 1957), s. 2 and the First Schedule. 3. The word and letter “Part A” omitted, ibid. STATEMENT OF OBJECTS AND REASONS “The High Courts (Seals) Ordinances, 1950 (13 of 1950). Was promulgated on the 26th January, 1950, with a view to provide for the use of seals of common form and design by the High Courts in the States. The Ordinances will cease to operate at the expiration of six week from the commencement of the current session of Parliament and the person Bill seeks to replace it by a permanent measure.” NEW DELHI V.J. PATEL. The 13th February, 1950."

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .highCourt, 1⟩,
  ⟨R1_s2, 24, txt!"a State shall", txt!"shall", .duty, .state, .nobody, 1⟩,
  ⟨R1_s2, 501, txt!"a Union territory shall", txt!"shall", .duty, .unionTerritory, .highCourt, 1⟩,
  ⟨R1_s2, 766, txt!"the Union territory. (3) The provisions of this shall", txt!"shall", .duty, .unionTerritory, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.HighCourtsSealsAct1950

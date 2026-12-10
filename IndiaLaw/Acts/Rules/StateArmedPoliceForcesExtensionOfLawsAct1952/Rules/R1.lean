import IndiaLaw.Acts.Rules.StateArmedPoliceForcesExtensionOfLawsAct1952.RuleKinds

namespace IndiaLaw.Acts.Rules.StateArmedPoliceForcesExtensionOfLawsAct1952
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the State Armed Police Forces (Extension of Laws) Act, 1952. (2) It extends to the whole of India ***."
def R1_s2 : T := txt!"In this Act, “armed police force” means any police force constituted by any of the enactments specified in the Schedule for the time being in force."
def R1_s3 : T := txt!"Where any detachment of an armed police force of a State is serving in any part of any other State, whether independently or by being attached to the police force of that other State, then, notwithstanding anything contained in section 3 of the Police Act, 1888 (III of 1888), every member of the said detachment, while discharging the functions of a police officer in that other State, shall continue to be subject to the same laws in respect of discipline and liabilities as would have been applicable to him, if he had been discharging those functions within the State to which the said force belongs."
def R1_s4 : T := txt!"The Central Government may, by notification in the Official Gazette, add to, or omit from, the Schedule any enactment and on the publication of such a notification, the Schedule shall be deemed to be amended accordingly. SCHEDULE (See section 2 and 4) 1. The Bengal Military Police Act, 1892 (V of 1892). 2. The Eastern Frontier Rifles (Bengal Battalion) Act, 1920 (Bengal Act No. II of 1920). 3. The Bombay State Reserve Police Force Act, 1951 (Bombay Act No. XXXVIII of 1951). 4. The Central Provinces and Berar Special Armed Constabulary Act, 1942 (C.P. and Berar Act No. VII of 1942). 5. The Madhya Bharat Special Armed Force Act, Samvat 2007 (Madhya Bharat Act No.75 of 1950). 6. The Orissa Military Police Act, 1946 (Orissa Act No. VII of 1946). 7. The Rajasthan Armed Constabulary Act, 1950 (Rajasthan Act No. XII of 1950). 8. The United Provinces Provincial Armed Constabulary Act, 1948 (U.P. Act No. XL of 1948). STATEMENT OF OBJECTS AND REASONS It sometimes becomes necessary for units of Special Armed Police Forces belonging to one State to serve in other States. When doing so their rights and liabilities are, under the Police Act, 1888, those of police officers of the State in which they happen to be serving at the time. It is considered that these special units should, wherever they may be serving be subject to the disciplinary liability imposed upon them by the Special Act constituting them. This Bill seeks to provide for this. N EW D ELHI : KAILAS NATH KATJU. The 19th May, 1952"

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .state, 1⟩,
  ⟨R1_s2, 38, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 380, txt!"State, shall", txt!"shall", .duty, .state, .nobody, 1⟩,
  ⟨R1_s4, 0, txt!"The Central Government may", txt!"may", .power, .centralGovernment, .nobody, 1⟩,
  ⟨R1_s4, 178, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.StateArmedPoliceForcesExtensionOfLawsAct1952

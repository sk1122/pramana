import IndiaLaw.Acts.Rules.SpecialCriminalCourtsJurisdictionAct1950.RuleKinds

namespace IndiaLaw.Acts.Rules.SpecialCriminalCourtsJurisdictionAct1950
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Special Criminal Courts (Jurisdiction) Act, 1950. (2) It extends to the whole of India except the territories which, immediately before the 1st November, 1956, were comprised in Part B States."
def R1_s2 : T := txt!"In this Act, “special criminal court” means any special court of criminal jurisdiction constituted by or under any law included in the Schedule."
def R1_s3 : T := txt!"Notwithstanding anything contained in any law for the time being in force, it shall be lawful for any special criminal court to try offences against laws with respect to any of the matters enumerated in List I in the Seventh Schedule to the Constitution, if such court is otherwise competent to try such offence under the law constituting it."
def R1_s4 : T := txt!"The Central Government may, by notification in the Official Gazette, add to the Schedule any other State law providing for the trial of offences by special criminal courts, and any such addition shall take effect as if such law had been included in the Schedule by this Act."
def R1_s5 : T := txt!"(1) The Special Criminal Courts (Jurisdiction) Ordinance, 1950 (7 of 1950) is hereby repealed. (2) Notwithstanding such repeal, anything done or any action taken in the exercise of any power conferred by or under the said Ordinance shall be deemed to have been done or taken in the exercise of the powers conferred by or under this Act, as if this Act were in force on the day on which such thing was done or action was taken. THE SCHEDULE (See section 2) Year No. Short title 1947 6 The Bombay Public Security Measures Act, 1947. 1948 62 The Central Provinces and Berar Public Safety Act, 1948. 1949 3 The West Bengal Special Courts Ordinance, 1949. 1950 10 The West Bengal Special Courts Act, 1950. 1950 19 The Assam Special Courts Act, 1950. 1949 21 The West Bengal Criminal Law Amendment (Special Courts) Act, 1949. 1952 1 The Tribunals of Criminal Jurisdiction Ordinance, 952 (West Bengal Ordinance. (1 of 1952). ________ STATEMENT OF OBJECTS AND REASONS With a view to speeding up to trial of certain offences against the public safety, Special Courts of criminal jurisdiction have been set up in some of the States under the State laws. These courts had no jurisdiction to try offences relating to matters enumerated in the Federal legislative List under the Seventh Schedule to the Government of India Act, 1935; and, in order to confer upon them such jurisdiction, the Special Criminal Courts (Jurisdiction) Ordinance, 1950 (VII of 1950) was promulgated on the 21st January, 1950. The Ordinance will cease to operate in due course and the present Bill seeks to replace it, with changes consequent on the Constitution, by an Act of parliament. N EW D ELHI; V.J. PATEL. The 14th February, 1950."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .court, 1⟩,
  ⟨R1_s2, 33, txt!"court” means", txt!"means", .definition, .court, .nobody, 1⟩,
  ⟨R1_s3, 78, txt!"shall", txt!"shall", .duty, .nobody, .court, 1⟩,
  ⟨R1_s4, 0, txt!"The Central Government may", txt!"may", .power, .centralGovernment, .state, 1⟩,
  ⟨R1_s4, 195, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 232, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.SpecialCriminalCourtsJurisdictionAct1950

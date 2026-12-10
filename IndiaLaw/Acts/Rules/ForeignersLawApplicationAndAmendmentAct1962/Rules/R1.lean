import IndiaLaw.Acts.Rules.ForeignersLawApplicationAndAmendmentAct1962.RuleKinds

namespace IndiaLaw.Acts.Rules.ForeignersLawApplicationAndAmendmentAct1962
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the Foreigners Law (Application and Amendment) Act, 1962."
def R1_s2 : T := txt!"Notwithstanding anything contained in any other law for the time being in force, the provisions of the Registration of Foreigners Act, 1939, and the Foreigners Act, 1946, and of the rules and orders made thereunder shall apply to and in relation to any person who, or either of whose parents, or any of whose grand-parents was at any time a citizen or subject of any country at war with, or committing external aggression against, India or of any other country assisting the country at war with, or committing such aggression against, India, as they apply to and in relation to foreigners as defined for the purposes of those Acts."
def R1_s4 : T := txt!"(1) The Foreigners Law (Application and Amendment) Ordinance, 1962 (5 of 1962), is hereby repealed. (2) Notwithstanding such repeal, anything done or any action taken under the said Ordinance shall be deemed to have been done or taken under this Act, as if this Act and commenced on the 26th October, 1962. STATEMENT OF OBJECTS AND REASONS In view of the present emergency, it is necessary that powers should be available to deal with any person not of Indian origin who was at birth a citizen or subject of any country at war with, or committing external aggression against, India or of any other country assisting the country at war with, or committing such aggression against, India but who may have subsequently acquired Indian citizenship in the same manner as a foreigner. It is also necessary to take powers to arrest and detain or confine these persons and the nationals of all such countries under the Foreigners Act, 1946, should the need arise. 2. Since the Parliament was not in session and immediate action had to be taken in the interests of national security, an Ordinance called the Foreigners Law (Application and Amendment) Ordinance, 1962, was promulgated on the 30th October, 1962, to take the above powers. The object of the Bill is to convert this Ordinance into an Act of Parliament. N EW D ELHI ; LAL BAHADUR. The 7th November, 1962."

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 215, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s4, 192, txt!"shall be deemed", txt!"shall be deemed", .definition, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.ForeignersLawApplicationAndAmendmentAct1962

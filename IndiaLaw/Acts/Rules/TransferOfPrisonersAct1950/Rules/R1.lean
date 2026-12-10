import IndiaLaw.Acts.Rules.TransferOfPrisonersAct1950.RuleKinds

namespace IndiaLaw.Acts.Rules.TransferOfPrisonersAct1950
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Transfer of Prisoners Act, 1950. (2) It extends to the whole of India * * *."
def R1_s2 : T := txt!"In this Act,— (a) “court” includes any officer lawfully exercising civil, criminal or revenue jurisdiction; (b) “Government” or “State Government”, in relation to a Part C State, means the administrator thereof; (c) “prison” includes any place which has been declared by State Government, by general or special order, to be a subsidiary jail."
def R1_s3 : T := txt!"(1) Where any person is confined in a prison in a State,— (a) under sentence of death, or (b) under, or in lieu of, a sentence of imprisonment or transportation, or (c) in default of payment of a fine, or (d) in default of giving security for keeping the peace or for maintaining good behaviour; the Government of that State may, with the consent of the Government of any other State, by order, provide for the removal of the prisoner from that prison to any prison in the other State. (2) The officer in charge of the prison to which any person is removed under sub-section (1) shall receive and detain him, so far as may be, according to the exigency of any writ, warrant or order of the court by which such person has been committed, or until such person is discharged or removed in due course of law. 4. Amendment of section 29, Act III of 1900. Rep. by the Repealing and Amending Act, 1957 (36 of 1957), s. 2 and Sch. I. STATEMENT OF OBJECTS AND REASONS Section 29 of the Prisoners’ Act, 1900, inter alia provides for the inter State transfer of prisoners between the States in Parts A, C and D of the First Schedule to the Constitution. There is no provision however, either in the Prisoners’ Act, 1900, or any other law for transfer of prisoners from prisons in those States to prisons in Part B States and vice versa. Cases may arise where the removal or transfer of prisoners from Parts A, C and D States to Part B States and vice versa, may be considered administratively desirable or necessary. This Bill is intended to provide legal sanction for such transfer or removals. N EW D ELHI ; VALLABHBHAI PATEL. The 27th February, 1950."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 23, txt!"court” includes", txt!"includes", .definition, .court, .nobody, 1⟩,
  ⟨R1_s2, 243, txt!"includes", txt!"includes", .definition, .nobody, .governmentOfTheState, 1⟩,
  ⟨R1_s3, 537, txt!"any person is removed under sub-section (1) shall", txt!"shall", .duty, .person, .court, 1⟩,
  ⟨R1_s3, 1309, txt!"States and vice versa. Cases may", txt!"may", .power, .state, .nobody, 1⟩,
  ⟨R1_s3, 1430, txt!"States and vice versa, may", txt!"may", .power, .state, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.TransferOfPrisonersAct1950

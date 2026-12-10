import IndiaLaw.Acts.Rules.JudgesProtectionAct1985.RuleKinds

namespace IndiaLaw.Acts.Rules.JudgesProtectionAct1985
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Judges (Protection) Act, 1985. (2) It extends to the whole of India ***."
def R1_s2 : T := txt!"In this Act, “Judge” means not only every person who is officially designated as a Judge, but also every person— (a) who is empowered by law to give in any legal proceeding a definitive judgment, or a judgment which, if not appealed against, would be definitive, or a judgment which, if confirmed by some other authority, would be definitive; or (b) who is one of a body of persons which body of persons is empowered by law to give such a judgment as is referred to in clause (a)."
def R1_s3 : T := txt!"(1) Notwithstanding anything contained in any other law for the time being in force and subject to the provisions of sub-section (2), no court shall entertain or continue any civil or criminal proceeding against any person who is or was a Judge for any act, thing or word committed, done or spoken by him when, or in the course of, acting or purporting to act in the discharge of his official or judicial duty or function. (2) Nothing in sub-section (1) shall debar or affect in any manner the power of the Central Government or the State Government or the Supreme Court of India or any High Court or any other authority under any law for the time being in force to take such action (whether by way of civil, criminal, or departmental proceedings or otherwise) against any person who is or was a Judge."
def R1_s4 : T := txt!"The provisions of this Act shall be in addition to, and not in derogation of, the provisions of any other law for the time being in force providing for protection of Judges. STATEMENT OF OBJECTS AND REASONS Judiciary is one of the main pillars of parliamentary democracy as envisaged by the Constitution. It is essential to provide for all immunities necessary to enable Judges to act fearlessly and impartially in the dis- charge of their judicial duties. It will be difficult for the Judges to function if their actions in court are made subject to legal proceedings, either civil or criminal, Hence, this Bill. N EW D ELHI ; A. K. SEN. The 12th August, 1985. 1. The words “except the State of Jammu and Kashmir” omitted by Act 34 of 2019, s. 95 and the Fifth Schedule"

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .judge, 1⟩,
  ⟨R1_s2, 16, txt!"Judge” means", txt!"means", .definition, .judge, .person, 1⟩,
  ⟨R1_s3, 137, txt!"court shall", txt!"shall", .duty, .court, .person, 1⟩,
  ⟨R1_s3, 454, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s4, 27, txt!"shall", txt!"shall", .duty, .nobody, .judge, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.JudgesProtectionAct1985

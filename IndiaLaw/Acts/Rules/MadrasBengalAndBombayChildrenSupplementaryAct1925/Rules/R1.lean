import IndiaLaw.Acts.Rules.MadrasBengalAndBombayChildrenSupplementaryAct1925.RuleKinds

namespace IndiaLaw.Acts.Rules.MadrasBengalAndBombayChildrenSupplementaryAct1925
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the Madras, Bengal and Bombay Children (Supplementary) Act, 1925."
def R1_s2 : T := txt!"The Madras Children Act, 1920 (Mad. Act IV of 1920.), the Bengal Children Act, 1922 (Ben. Act II of 1922.), and the Bombay Children Act, 1924 (Bom. Act XIII of 1924.), shall, so far as regards the appellate and revisional jurisdiction conferred by the said Acts on the High Courts of Judicature at Madras, at Fort William in Bengal and at Bombay, respectively, be as valid as if the said Acts had been passed by the Indian Legislature."

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 168, txt!"shall", txt!"shall", .duty, .nobody, .highCourt, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.MadrasBengalAndBombayChildrenSupplementaryAct1925

import IndiaLaw.Acts.Rules.SupremeCourtEnlargementOfCriminalAppellateJurisdictionAct1970.RuleKinds

namespace IndiaLaw.Acts.Rules.SupremeCourtEnlargementOfCriminalAppellateJurisdictionAct1970
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Supreme Court (Enlargement of Criminal Appellate Jurisdiction) Act, 1970. (2) It extends to the whole of India ***."
def R1_s2 : T := txt!"Without prejudice to the powers conferred on the Supreme Court by clause (1) of article 134 of the Constitution, an appeal shall lie to the Supreme Court from any judgment, final order or sentence in a criminal proceeding of a High Court in the territory of India if the High Court— (a) has on appeal reversed an order of acquittal of an accused person and sentenced him to imprisonment for life or to imprisonment for a period of not less than ten years; (b) has withdrawn for trial before itself any case from any court subordinate to its authority and has in such trial convicted the accused person and sentenced him to imprisonment for life or to imprisonment for a period of not less than ten years."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .supremeCourt, 1⟩,
  ⟨R1_s2, 45, txt!"the Supreme Court by clause (1) of article 134 of the Constitution, an appeal shall", txt!"shall", .duty, .supremeCourt, .highCourt, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.SupremeCourtEnlargementOfCriminalAppellateJurisdictionAct1970

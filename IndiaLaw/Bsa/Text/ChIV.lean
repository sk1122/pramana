import IndiaLaw.Kernel

namespace IndiaLaw.Bsa.Text
open IndiaLaw

/-- Chapter IV: OF ORAL EVIDENCE -/
def chIV : List SectionText := [
  { num := 54, heading := "Proof of facts by oral evidence.", subs := [
      ⟨"", .body, "All facts, except the contents of documents may be proved by oral evidence."⟩] },
  { num := 55, heading := "Oral evidence to be direct.", subs := [
      ⟨"", .body, "Oral evidence shall, in all cases whatever, be direct; if it refers to,—"⟩,
      ⟨"(i)", .subclause, "a fact which could be seen, it must be the evidence of a witness who says he saw it;"⟩,
      ⟨"(ii)", .subclause, "a fact which could be heard, it must be the evidence of a witness who says he heard it;"⟩,
      ⟨"(iii)", .subclause, "a fact which could be perceived by any other sense or in any other manner, it must be the evidence of a witness who says he perceived it by that sense or in that manner;"⟩,
      ⟨"(iv)", .subclause, "an opinion or to the grounds on which that opinion is held, it must be the evidence of the person who holds that opinion on those grounds:"⟩,
      ⟨"(iv)/proviso", .proviso, "Provided that the opinions of experts expressed in any treatise commonly offered for sale, and the grounds on which such opinions are held, may be proved by the production of such treatises if the author is dead or cannot be found, or has become incapable of giving evidence, or cannot be called as a witness without an amount of delay or expense which the Court regards as unreasonable:"⟩,
      ⟨"(iv)/proviso/proviso", .proviso, "Provided further that, if oral evidence refers to the existence or condition of any material thing other than a document, the Court may, if it thinks fit, require the production of such material thing for its inspection."⟩] }]

end IndiaLaw.Bsa.Text

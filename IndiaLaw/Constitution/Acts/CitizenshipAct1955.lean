import IndiaLaw.Constitution.Index

/-! citizenship-act-1955: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.CitizenshipAct1955
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"citizenship-act-1955", "5", "(5)"⟩, ⟨"coi", "8", ""⟩, "article 8"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(4)"⟩, ⟨"coi-sch", "6", ""⟩, "the Sixth Schedule"⟩,
  ⟨⟨"citizenship-act-1955", "7B", "(2)(a)"⟩, ⟨"coi", "16", ""⟩, "article 16"⟩,
  ⟨⟨"citizenship-act-1955", "7B", "(2)(b)"⟩, ⟨"coi", "58", ""⟩, "article 58"⟩,
  ⟨⟨"citizenship-act-1955", "7B", "(2)(c)"⟩, ⟨"coi", "66", ""⟩, "article 66"⟩,
  ⟨⟨"citizenship-act-1955", "7B", "(2)(d)"⟩, ⟨"coi", "124", ""⟩, "article 124"⟩,
  ⟨⟨"citizenship-act-1955", "7B", "(2)(e)"⟩, ⟨"coi", "217", ""⟩, "article 217"⟩,
  ⟨⟨"citizenship-act-1955", "10", "(1)"⟩, ⟨"coi", "5", "(c)"⟩, "clause (c) of article 5"⟩,
  ⟨⟨"citizenship-act-1955", "10", "(1)"⟩, ⟨"coi", "6", ""⟩, "article 6"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.CitizenshipAct1955

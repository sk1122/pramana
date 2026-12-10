import IndiaLaw.Constitution.Index

/-! bnss: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.Bnss
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"bnss", "1", "(2)/expl1"⟩, ⟨"coi-sch", "6", "20"⟩, "paragraph 20 of the Sixth Schedule to the Constitution"⟩,
  ⟨⟨"bnss", "218", "(1)(b)/proviso"⟩, ⟨"coi", "356", "(1)"⟩, "clause (1) of article 356"⟩,
  ⟨⟨"bnss", "218", "(4)"⟩, ⟨"coi", "356", "(1)"⟩, "clause (1) of article 356"⟩,
  ⟨⟨"bnss", "295", ""⟩, ⟨"coi", "226", ""⟩, "articles 226 and 227"⟩,
  ⟨⟨"bnss", "295", ""⟩, ⟨"coi", "227", ""⟩, "articles 226 and 227"⟩,
  ⟨⟨"bnss", "455", "(1)"⟩, ⟨"coi", "134", "(1)(a)"⟩, "sub-clause (a) or sub-clause (b) of clause (1) of article 134"⟩,
  ⟨⟨"bnss", "455", "(1)"⟩, ⟨"coi", "134", "(1)(b)"⟩, "sub-clause (a) or sub-clause (b) of clause (1) of article 134"⟩,
  ⟨⟨"bnss", "455", "(2)"⟩, ⟨"coi", "134", "(1)(c)"⟩, "sub-clause (c) of clause (1) of article 134"⟩,
  ⟨⟨"bnss", "455", "(3)"⟩, ⟨"coi", "136", ""⟩, "article 136"⟩,
  ⟨⟨"bnss", "472", "(1)"⟩, ⟨"coi", "161", ""⟩, "article 161"⟩,
  ⟨⟨"bnss", "472", "(7)"⟩, ⟨"coi", "161", ""⟩, "article 161"⟩,
  ⟨⟨"bnss", "522", ""⟩, ⟨"coi", "227", ""⟩, "article 227"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.Bnss

import IndiaLaw.Constitution.Index

/-! gram-nyayalayas-act-2008: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.GramNyayalayasAct2008
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"gram-nyayalayas-act-2008", "1", "(2)/expl1"⟩, ⟨"coi-sch", "6", "20"⟩, "paragraph 20 of the Sixth Schedule to the Constitution"⟩,
  ⟨⟨"gram-nyayalayas-act-2008", "2", "(b)"⟩, ⟨"coi", "243B", ""⟩, "article 243B"⟩,
  ⟨⟨"gram-nyayalayas-act-2008", "2", "(f)"⟩, ⟨"coi", "243B", ""⟩, "article 243B"⟩,
  ⟨⟨"gram-nyayalayas-act-2008", "2", "(i)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩,
  ⟨⟨"gram-nyayalayas-act-2008", "33", "(7)/proviso"⟩, ⟨"coi", "32", ""⟩, "articles 32 and 226"⟩,
  ⟨⟨"gram-nyayalayas-act-2008", "33", "(7)/proviso"⟩, ⟨"coi", "226", ""⟩, "articles 32 and 226"⟩,
  ⟨⟨"gram-nyayalayas-act-2008", "34", "(6)/proviso"⟩, ⟨"coi", "32", ""⟩, "articles 32 and 226"⟩,
  ⟨⟨"gram-nyayalayas-act-2008", "34", "(6)/proviso"⟩, ⟨"coi", "226", ""⟩, "articles 32 and 226"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.GramNyayalayasAct2008

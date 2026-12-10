import IndiaLaw.Constitution.Index

/-! official-languages-act-1963: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.OfficialLanguagesAct1963
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"official-languages-act-1963", "6", ""⟩, ⟨"coi", "348", "(3)"⟩, "clause (3) of article 348"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.OfficialLanguagesAct1963

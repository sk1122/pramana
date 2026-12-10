import IndiaLaw.Constitution.Index

/-! delhi-police-act-1978: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.DelhiPoliceAct1978
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"delhi-police-act-1978", "2", "(a)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩,
  ⟨⟨"delhi-police-act-1978", "21", "(1)"⟩, ⟨"coi", "311", ""⟩, "article 311"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.DelhiPoliceAct1978

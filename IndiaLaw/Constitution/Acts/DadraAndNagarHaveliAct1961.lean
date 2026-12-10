import IndiaLaw.Constitution.Index

/-! dadra-and-nagar-haveli-act-1961: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.DadraAndNagarHaveliAct1961
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"dadra-and-nagar-haveli-act-1961", "2", "(a)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.DadraAndNagarHaveliAct1961

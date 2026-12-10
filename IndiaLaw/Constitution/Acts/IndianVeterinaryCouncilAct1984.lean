import IndiaLaw.Constitution.Index

/-! indian-veterinary-council-act-1984: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.IndianVeterinaryCouncilAct1984
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"indian-veterinary-council-act-1984", "1", "(2)"⟩, ⟨"coi", "252", "(1)"⟩, "clause (1) of article 252"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.IndianVeterinaryCouncilAct1984

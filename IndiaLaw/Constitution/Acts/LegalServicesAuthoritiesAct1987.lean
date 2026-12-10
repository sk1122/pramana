import IndiaLaw.Constitution.Index

/-! legal-services-authorities-act-1987: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.LegalServicesAuthoritiesAct1987
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"legal-services-authorities-act-1987", "2", "(i)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩,
  ⟨⟨"legal-services-authorities-act-1987", "12", "(b)"⟩, ⟨"coi", "23", ""⟩, "article 23"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.LegalServicesAuthoritiesAct1987

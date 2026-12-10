import IndiaLaw.Constitution.Index

/-! information-technology-act-2000: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.InformationTechnologyAct2000
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"information-technology-act-2000", "2", "(1)(e)(i)"⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩,
  ⟨⟨"information-technology-act-2000", "2", "(1)(e)(ii)"⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩,
  ⟨⟨"information-technology-act-2000", "2", "(1)(y)"⟩, ⟨"coi", "357", "(1)(a)"⟩, "sub-clause (a) of clause (1) of article 357"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.InformationTechnologyAct2000

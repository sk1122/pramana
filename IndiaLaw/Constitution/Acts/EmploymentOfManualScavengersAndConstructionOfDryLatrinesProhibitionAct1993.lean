import IndiaLaw.Constitution.Index

/-! employment-of-manual-scavengers-and-construction-of-dry-latrines-prohibition-act-1993: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.EmploymentOfManualScavengersAndConstructionOfDryLatrinesProhibitionAct1993
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"employment-of-manual-scavengers-and-construction-of-dry-latrines-prohibition-act-1993", "1", "(2)"⟩, ⟨"coi", "252", "(1)"⟩, "clause (1) of article 252"⟩,
  ⟨⟨"employment-of-manual-scavengers-and-construction-of-dry-latrines-prohibition-act-1993", "1", "(3)"⟩, ⟨"coi", "252", "(1)"⟩, "clause (1) of article 252"⟩,
  ⟨⟨"employment-of-manual-scavengers-and-construction-of-dry-latrines-prohibition-act-1993", "2", "(m)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.EmploymentOfManualScavengersAndConstructionOfDryLatrinesProhibitionAct1993

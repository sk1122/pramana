import IndiaLaw.Constitution.Index

/-! manipur-courts-act-1955: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.ManipurCourtsAct1955
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"manipur-courts-act-1955", "4", "(2)"⟩, ⟨"coi", "217", "(2)"⟩, "clause (2) of article 217"⟩,
  ⟨⟨"manipur-courts-act-1955", "46", ""⟩, ⟨"coi", "132", ""⟩, "articles 132, 133 and 134"⟩,
  ⟨⟨"manipur-courts-act-1955", "46", ""⟩, ⟨"coi", "133", ""⟩, "articles 132, 133 and 134"⟩,
  ⟨⟨"manipur-courts-act-1955", "46", ""⟩, ⟨"coi", "134", ""⟩, "articles 132, 133 and 134"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.ManipurCourtsAct1955

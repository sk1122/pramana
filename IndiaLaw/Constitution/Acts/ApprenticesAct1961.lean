import IndiaLaw.Constitution.Index

/-! apprentices-act-1961: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.ApprenticesAct1961
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"apprentices-act-1961", "3A", "(2)/expl1"⟩, ⟨"coi", "366", "(24)"⟩, "clauses (24) and (25) of article 366"⟩,
  ⟨⟨"apprentices-act-1961", "3A", "(2)/expl1"⟩, ⟨"coi", "366", "(25)"⟩, "clauses (24) and (25) of article 366"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.ApprenticesAct1961

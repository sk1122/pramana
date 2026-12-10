import IndiaLaw.Corpus.R.AssamAlterationOfBoundariesAct1951

namespace IndiaLaw.Corpus.R.AssamAlterationOfBoundariesAct1951
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"assam-alteration-of-boundaries-act-1951", "3", ""⟩, ⟨"assam-alteration-of-boundaries-act-1951", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.AssamAlterationOfBoundariesAct1951

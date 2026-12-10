import IndiaLaw.Corpus.R.ImmigrantsExpulsionFromAssamAct1950

namespace IndiaLaw.Corpus.R.ImmigrantsExpulsionFromAssamAct1950
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"immigrants-expulsion-from-assam-act-1950", "3", ""⟩, ⟨"immigrants-expulsion-from-assam-act-1950", "2", ""⟩, "section 2"⟩,
  ⟨⟨"immigrants-expulsion-from-assam-act-1950", "5", "(a)"⟩, ⟨"immigrants-expulsion-from-assam-act-1950", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ImmigrantsExpulsionFromAssamAct1950

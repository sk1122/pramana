import IndiaLaw.Corpus.R.NationalWaterwaysAct2016

namespace IndiaLaw.Corpus.R.NationalWaterwaysAct2016
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"national-waterways-act-2016", "2", "(1)"⟩, ⟨"national-waterways-act-2016", "5", "(1)"⟩, "sub-section (1) of section 5"⟩,
  ⟨⟨"national-waterways-act-2016", "2", "(2)"⟩, ⟨"national-waterways-act-2016", "2", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-waterways-act-2016", "3", ""⟩, ⟨"national-waterways-act-2016", "2", "(1)"⟩, "sub-sections (1) and (2) of section 2"⟩,
  ⟨⟨"national-waterways-act-2016", "3", ""⟩, ⟨"national-waterways-act-2016", "2", "(2)"⟩, "sub-sections (1) and (2) of section 2"⟩,
  ⟨⟨"national-waterways-act-2016", "4", ""⟩, ⟨"national-waterways-act-2016", "2", ""⟩, "section 2"⟩,
  ⟨⟨"national-waterways-act-2016", "5", "(2)"⟩, ⟨"national-waterways-act-2016", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-waterways-act-2016", "5", "(2)"⟩, ⟨"national-waterways-act-2016", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NationalWaterwaysAct2016

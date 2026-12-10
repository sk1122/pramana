import IndiaLaw.Corpus.R.DivorceAct1869

namespace IndiaLaw.Corpus.R.DivorceAct1869
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"divorce-act-1869", "10", "(2)"⟩, ⟨"divorce-act-1869", "10", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"divorce-act-1869", "17", ""⟩, ⟨"divorce-act-1869", "8", ""⟩, "section 8"⟩,
  ⟨⟨"divorce-act-1869", "17", ""⟩, ⟨"divorce-act-1869", "16", ""⟩, "section 16"⟩,
  ⟨⟨"divorce-act-1869", "17", ""⟩, ⟨"divorce-act-1869", "14", ""⟩, "section 14"⟩,
  ⟨⟨"divorce-act-1869", "61", ""⟩, ⟨"divorce-act-1869", "2", ""⟩, "sections 2 and 10"⟩,
  ⟨⟨"divorce-act-1869", "61", ""⟩, ⟨"divorce-act-1869", "10", ""⟩, "sections 2 and 10"⟩,
  ⟨⟨"divorce-act-1869", "62", ""⟩, ⟨"divorce-act-1869", "10", ""⟩, "sections 10 and 34"⟩,
  ⟨⟨"divorce-act-1869", "62", ""⟩, ⟨"divorce-act-1869", "34", ""⟩, "sections 10 and 34"⟩,
  ⟨⟨"divorce-act-1869", "62", ""⟩, ⟨"divorce-act-1869", "18", ""⟩, "section 18"⟩,
  ⟨⟨"divorce-act-1869", "62", ""⟩, ⟨"divorce-act-1869", "22", ""⟩, "section 22"⟩,
  ⟨⟨"divorce-act-1869", "62", ""⟩, ⟨"divorce-act-1869", "24", ""⟩, "section 24"⟩,
  ⟨⟨"divorce-act-1869", "62", ""⟩, ⟨"divorce-act-1869", "27", ""⟩, "section 27"⟩,
  ⟨⟨"divorce-act-1869", "62", ""⟩, ⟨"divorce-act-1869", "36", ""⟩, "section 36"⟩,
  ⟨⟨"divorce-act-1869", "62", ""⟩, ⟨"divorce-act-1869", "49", ""⟩, "section 49"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DivorceAct1869

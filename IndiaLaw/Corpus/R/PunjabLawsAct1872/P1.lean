import IndiaLaw.Corpus.R.PunjabLawsAct1872

namespace IndiaLaw.Corpus.R.PunjabLawsAct1872
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"punjab-laws-act-1872", "2", ""⟩, ⟨"punjab-laws-act-1872", "1", ""⟩, "Section 1"⟩,
  ⟨⟨"punjab-laws-act-1872", "4", ""⟩, ⟨"punjab-laws-act-1872", "3", ""⟩, "Section 3"⟩,
  ⟨⟨"punjab-laws-act-1872", "9", ""⟩, ⟨"punjab-laws-act-1872", "2", ""⟩, "Section 2"⟩,
  ⟨⟨"punjab-laws-act-1872", "10", ""⟩, ⟨"punjab-laws-act-1872", "2", ""⟩, "Section 2"⟩,
  ⟨⟨"punjab-laws-act-1872", "11", ""⟩, ⟨"punjab-laws-act-1872", "2", ""⟩, "Section 2"⟩,
  ⟨⟨"punjab-laws-act-1872", "12", ""⟩, ⟨"punjab-laws-act-1872", "2", ""⟩, "Section 2"⟩,
  ⟨⟨"punjab-laws-act-1872", "13", ""⟩, ⟨"punjab-laws-act-1872", "2", ""⟩, "Section 2"⟩,
  ⟨⟨"punjab-laws-act-1872", "14", ""⟩, ⟨"punjab-laws-act-1872", "2", ""⟩, "Section 2"⟩,
  ⟨⟨"punjab-laws-act-1872", "15", ""⟩, ⟨"punjab-laws-act-1872", "2", ""⟩, "Section 2"⟩,
  ⟨⟨"punjab-laws-act-1872", "16", ""⟩, ⟨"punjab-laws-act-1872", "2", ""⟩, "Section 2"⟩,
  ⟨⟨"punjab-laws-act-1872", "17", ""⟩, ⟨"punjab-laws-act-1872", "2", ""⟩, "Section 2"⟩,
  ⟨⟨"punjab-laws-act-1872", "18", ""⟩, ⟨"punjab-laws-act-1872", "2", ""⟩, "Section 2"⟩,
  ⟨⟨"punjab-laws-act-1872", "19", ""⟩, ⟨"punjab-laws-act-1872", "2", ""⟩, "Section 2"⟩,
  ⟨⟨"punjab-laws-act-1872", "20", ""⟩, ⟨"punjab-laws-act-1872", "2", ""⟩, "Section 2"⟩,
  ⟨⟨"punjab-laws-act-1872", "34", ""⟩, ⟨"punjab-laws-act-1872", "2", ""⟩, "Section 2"⟩,
  ⟨⟨"punjab-laws-act-1872", "35", ""⟩, ⟨"punjab-laws-act-1872", "2", ""⟩, "Section 2"⟩,
  ⟨⟨"punjab-laws-act-1872", "36", ""⟩, ⟨"punjab-laws-act-1872", "2", ""⟩, "Section 2"⟩,
  ⟨⟨"punjab-laws-act-1872", "37", ""⟩, ⟨"punjab-laws-act-1872", "2", ""⟩, "Section 2"⟩,
  ⟨⟨"punjab-laws-act-1872", "38", ""⟩, ⟨"punjab-laws-act-1872", "2", ""⟩, "Section 2"⟩,
  ⟨⟨"punjab-laws-act-1872", "39A", "(i)"⟩, ⟨"punjab-laws-act-1872", "39A", "(g)"⟩, "clauses (g) and (h)"⟩,
  ⟨⟨"punjab-laws-act-1872", "39A", "(i)"⟩, ⟨"punjab-laws-act-1872", "39A", "(h)"⟩, "clauses (g) and (h)"⟩,
  ⟨⟨"punjab-laws-act-1872", "39A", "(k)"⟩, ⟨"punjab-laws-act-1872", "39A", "(j)"⟩, "clause (j)"⟩,
  ⟨⟨"punjab-laws-act-1872", "39A", "(l)"⟩, ⟨"punjab-laws-act-1872", "39A", "(j)"⟩, "clause (j)"⟩,
  ⟨⟨"punjab-laws-act-1872", "39C", ""⟩, ⟨"punjab-laws-act-1872", "39A", ""⟩, "section 39A"⟩,
  ⟨⟨"punjab-laws-act-1872", "39D", ""⟩, ⟨"punjab-laws-act-1872", "39C", ""⟩, "section 39C"⟩,
  ⟨⟨"punjab-laws-act-1872", "50", ""⟩, ⟨"punjab-laws-act-1872", "43", ""⟩, "sections 43 to 48"⟩,
  ⟨⟨"punjab-laws-act-1872", "50", ""⟩, ⟨"punjab-laws-act-1872", "44", ""⟩, "sections 43 to 48"⟩,
  ⟨⟨"punjab-laws-act-1872", "50", ""⟩, ⟨"punjab-laws-act-1872", "45", ""⟩, "sections 43 to 48"⟩,
  ⟨⟨"punjab-laws-act-1872", "50", ""⟩, ⟨"punjab-laws-act-1872", "46", ""⟩, "sections 43 to 48"⟩,
  ⟨⟨"punjab-laws-act-1872", "50", ""⟩, ⟨"punjab-laws-act-1872", "47", ""⟩, "sections 43 to 48"⟩,
  ⟨⟨"punjab-laws-act-1872", "50", ""⟩, ⟨"punjab-laws-act-1872", "48", ""⟩, "sections 43 to 48"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PunjabLawsAct1872

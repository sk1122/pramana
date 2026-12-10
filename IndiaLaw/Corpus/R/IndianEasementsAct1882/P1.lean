import IndiaLaw.Corpus.R.IndianEasementsAct1882

namespace IndiaLaw.Corpus.R.IndianEasementsAct1882
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"indian-easements-act-1882", "1", ""⟩, ⟨"indian-easements-act-1882", "1", ""⟩, "section 1 of the Indian Easements Act, 1882"⟩,
  ⟨⟨"indian-easements-act-1882", "3", ""⟩, ⟨"indian-easements-act-1882", "15", ""⟩, "sections 15 and 16"⟩,
  ⟨⟨"indian-easements-act-1882", "3", ""⟩, ⟨"indian-easements-act-1882", "16", ""⟩, "sections 15 and 16"⟩,
  ⟨⟨"indian-easements-act-1882", "9", ""⟩, ⟨"indian-easements-act-1882", "8", ""⟩, "section 8"⟩,
  ⟨⟨"indian-easements-act-1882", "10", ""⟩, ⟨"indian-easements-act-1882", "8", ""⟩, "section 8"⟩,
  ⟨⟨"indian-easements-act-1882", "13", "(e)"⟩, ⟨"indian-easements-act-1882", "13", "(a)"⟩, "clauses (a), (c) and (e)"⟩,
  ⟨⟨"indian-easements-act-1882", "13", "(e)"⟩, ⟨"indian-easements-act-1882", "13", "(c)"⟩, "clauses (a), (c) and (e)"⟩,
  ⟨⟨"indian-easements-act-1882", "13", "(e)"⟩, ⟨"indian-easements-act-1882", "13", "(e)"⟩, "clauses (a), (c) and (e)"⟩,
  ⟨⟨"indian-easements-act-1882", "14", ""⟩, ⟨"indian-easements-act-1882", "13", ""⟩, "section 13"⟩,
  ⟨⟨"indian-easements-act-1882", "17", ""⟩, ⟨"indian-easements-act-1882", "15", ""⟩, "section 15"⟩,
  ⟨⟨"indian-easements-act-1882", "23", ""⟩, ⟨"indian-easements-act-1882", "22", ""⟩, "section 22"⟩,
  ⟨⟨"indian-easements-act-1882", "33", ""⟩, ⟨"indian-easements-act-1882", "34", ""⟩, "section 34"⟩,
  ⟨⟨"indian-easements-act-1882", "35", ""⟩, ⟨"indian-easements-act-1882", "52", ""⟩, "sections 52 to 57"⟩,
  ⟨⟨"indian-easements-act-1882", "35", ""⟩, ⟨"indian-easements-act-1882", "53", ""⟩, "sections 52 to 57"⟩,
  ⟨⟨"indian-easements-act-1882", "35", ""⟩, ⟨"indian-easements-act-1882", "54", ""⟩, "sections 52 to 57"⟩,
  ⟨⟨"indian-easements-act-1882", "35", ""⟩, ⟨"indian-easements-act-1882", "55", ""⟩, "sections 52 to 57"⟩,
  ⟨⟨"indian-easements-act-1882", "35", ""⟩, ⟨"indian-easements-act-1882", "56", ""⟩, "sections 52 to 57"⟩,
  ⟨⟨"indian-easements-act-1882", "35", ""⟩, ⟨"indian-easements-act-1882", "57", ""⟩, "sections 52 to 57"⟩,
  ⟨⟨"indian-easements-act-1882", "36", ""⟩, ⟨"indian-easements-act-1882", "24", ""⟩, "section 24"⟩,
  ⟨⟨"indian-easements-act-1882", "37", ""⟩, ⟨"indian-easements-act-1882", "10", ""⟩, "section 10"⟩,
  ⟨⟨"indian-easements-act-1882", "44", ""⟩, ⟨"indian-easements-act-1882", "14", ""⟩, "section 14"⟩,
  ⟨⟨"indian-easements-act-1882", "46", ""⟩, ⟨"indian-easements-act-1882", "41", ""⟩, "section 41"⟩,
  ⟨⟨"indian-easements-act-1882", "48", ""⟩, ⟨"indian-easements-act-1882", "47", ""⟩, "section 47"⟩,
  ⟨⟨"indian-easements-act-1882", "50", ""⟩, ⟨"indian-easements-act-1882", "26", ""⟩, "section 26"⟩,
  ⟨⟨"indian-easements-act-1882", "51", ""⟩, ⟨"indian-easements-act-1882", "45", ""⟩, "section 45"⟩,
  ⟨⟨"indian-easements-act-1882", "51", "(b)"⟩, ⟨"indian-easements-act-1882", "46", ""⟩, "section 46"⟩,
  ⟨⟨"indian-easements-act-1882", "51", "(b)"⟩, ⟨"indian-easements-act-1882", "47", ""⟩, "section 47"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.IndianEasementsAct1882

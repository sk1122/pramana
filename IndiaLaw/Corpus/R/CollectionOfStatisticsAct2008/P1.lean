import IndiaLaw.Corpus.R.CollectionOfStatisticsAct2008

namespace IndiaLaw.Corpus.R.CollectionOfStatisticsAct2008
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"collection-of-statistics-act-2008", "2", "(b)(i)"⟩, ⟨"collection-of-statistics-act-2008", "3", ""⟩, "section 3"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "2", "(da)"⟩, ⟨"collection-of-statistics-act-2008", "3A", "(1)"⟩, "sub-section (1) of section 3A"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "2", "(i)"⟩, ⟨"collection-of-statistics-act-2008", "4", ""⟩, "section 4"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "2", "(i)"⟩, ⟨"collection-of-statistics-act-2008", "3", ""⟩, "section 3"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "4", "(4)"⟩, ⟨"collection-of-statistics-act-2008", "4", "(2)"⟩, "sub-sections (2) and (3)"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "4", "(4)"⟩, ⟨"collection-of-statistics-act-2008", "4", "(3)"⟩, "sub-sections (2) and (3)"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "4", "(6)"⟩, ⟨"collection-of-statistics-act-2008", "4", "(5)"⟩, "sub-section (5)"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "4", "(6)"⟩, ⟨"collection-of-statistics-act-2008", "3", ""⟩, "section 3"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "5", "(a)"⟩, ⟨"collection-of-statistics-act-2008", "4", "(5)"⟩, "sub-section (5) of section 4"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "9", "(1)"⟩, ⟨"collection-of-statistics-act-2008", "6", ""⟩, "section 6"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "9", "(5)"⟩, ⟨"collection-of-statistics-act-2008", "9", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "10", ""⟩, ⟨"collection-of-statistics-act-2008", "9", ""⟩, "section 9"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "11", "(1)"⟩, ⟨"collection-of-statistics-act-2008", "9", ""⟩, "section 9"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "12", ""⟩, ⟨"collection-of-statistics-act-2008", "9", ""⟩, "section 9"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "15", "(2)"⟩, ⟨"collection-of-statistics-act-2008", "15", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "15A", "(1)"⟩, ⟨"collection-of-statistics-act-2008", "15", ""⟩, "section 15"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "15B", "(4)"⟩, ⟨"collection-of-statistics-act-2008", "15B", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "33", "(2)(a)"⟩, ⟨"collection-of-statistics-act-2008", "3", ""⟩, "section 3"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "33", "(2)(aa)"⟩, ⟨"collection-of-statistics-act-2008", "3A", "(2)"⟩, "sub-section (2) of section 3A"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "33", "(2)(b)"⟩, ⟨"collection-of-statistics-act-2008", "4", "(3)"⟩, "sub-section (3) of section 4"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "33", "(2)(d)"⟩, ⟨"collection-of-statistics-act-2008", "8", ""⟩, "section 8"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "33", "(2)(da)"⟩, ⟨"collection-of-statistics-act-2008", "9", "(1)"⟩, "sub-section (1) of section 9"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "33", "(2)(db)"⟩, ⟨"collection-of-statistics-act-2008", "15A", "(1)"⟩, "sub-section (1) of section 15A"⟩,
  ⟨⟨"collection-of-statistics-act-2008", "33", "(2)(dc)"⟩, ⟨"collection-of-statistics-act-2008", "15B", "(1)"⟩, "sub-section (1) of section 15B"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CollectionOfStatisticsAct2008

import IndiaLaw.Corpus.R.ScheduledAreasAssimilationOfLawsAct1951

namespace IndiaLaw.Corpus.R.ScheduledAreasAssimilationOfLawsAct1951
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"scheduled-areas-assimilation-of-laws-act-1951", "2", "(a)"⟩, ⟨"scheduled-areas-assimilation-of-laws-act-1951", "1", "(2)"⟩, "sub-section (2) of section 1"⟩,
  ⟨⟨"scheduled-areas-assimilation-of-laws-act-1951", "3", "(1)"⟩, ⟨"general-clauses-act-1897", "6", ""⟩, "section 6 of the General Clauses Act, 1897"⟩,
  ⟨⟨"scheduled-areas-assimilation-of-laws-act-1951", "4", ""⟩, ⟨"scheduled-areas-assimilation-of-laws-act-1951", "3", ""⟩, "section 3"⟩,
  ⟨⟨"scheduled-areas-assimilation-of-laws-act-1951", "5", ""⟩, ⟨"scheduled-areas-assimilation-of-laws-act-1951", "3", ""⟩, "section 3"⟩,
  ⟨⟨"scheduled-areas-assimilation-of-laws-act-1951", "6", ""⟩, ⟨"scheduled-areas-assimilation-of-laws-act-1951", "3", ""⟩, "section 3"⟩,
  ⟨⟨"scheduled-areas-assimilation-of-laws-act-1951", "6", ""⟩, ⟨"scheduled-areas-assimilation-of-laws-act-1951", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ScheduledAreasAssimilationOfLawsAct1951

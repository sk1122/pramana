import IndiaLaw.Corpus.R.ScheduledAreasAssimilationOfLawsAct1953

namespace IndiaLaw.Corpus.R.ScheduledAreasAssimilationOfLawsAct1953
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"scheduled-areas-assimilation-of-laws-act-1953", "2", "(a)"⟩, ⟨"scheduled-areas-assimilation-of-laws-act-1953", "1", "(2)"⟩, "sub-section (2) of section 1"⟩,
  ⟨⟨"scheduled-areas-assimilation-of-laws-act-1953", "3", "(1)"⟩, ⟨"general-clauses-act-1897", "6", ""⟩, "section 6 of the General Clauses Act, 1897"⟩,
  ⟨⟨"scheduled-areas-assimilation-of-laws-act-1953", "4", ""⟩, ⟨"scheduled-areas-assimilation-of-laws-act-1953", "3", ""⟩, "section 3"⟩,
  ⟨⟨"scheduled-areas-assimilation-of-laws-act-1953", "5", ""⟩, ⟨"scheduled-areas-assimilation-of-laws-act-1953", "3", ""⟩, "section 3"⟩,
  ⟨⟨"scheduled-areas-assimilation-of-laws-act-1953", "6", ""⟩, ⟨"scheduled-areas-assimilation-of-laws-act-1953", "3", ""⟩, "section 3"⟩,
  ⟨⟨"scheduled-areas-assimilation-of-laws-act-1953", "6", ""⟩, ⟨"scheduled-areas-assimilation-of-laws-act-1953", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ScheduledAreasAssimilationOfLawsAct1953

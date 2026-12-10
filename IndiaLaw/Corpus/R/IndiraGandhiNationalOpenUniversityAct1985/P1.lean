import IndiaLaw.Corpus.R.IndiraGandhiNationalOpenUniversityAct1985

namespace IndiaLaw.Corpus.R.IndiraGandhiNationalOpenUniversityAct1985
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "5", "(2)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "7", "(2)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "8", "(2)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "8", "(3)"⟩, "sub-sections (3) and (4)"⟩,
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "8", "(2)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "8", "(4)"⟩, "sub-sections (3) and (4)"⟩,
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "8", "(4)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "8", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "25", "(2)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "25", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "25", "(5)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "25", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "28", "(3)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "28", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "30", "(2)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "30", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "31", "(1)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "30", ""⟩, "section 30"⟩,
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "31", "(2)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "2", ""⟩, "section 2 thereof"⟩,
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "40", "(2)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "4", ""⟩, "section 4"⟩,
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "40", "(2)(i)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "24", ""⟩, "section 24"⟩,
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "40", "(2)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "40", "(3)"⟩, "clause (3)"⟩,
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "40", "(3)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "40", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "40", "(5)(i)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "40", "(5)(i)"⟩, "sub-clause (i)"⟩,
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "40", "(2)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "40", "(6)"⟩, "clause (6)"⟩,
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "40", "(2)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "40", "(2)(a)"⟩, "sub-clause (a)"⟩,
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "40", "(4)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "40", "(3)"⟩, "clause (3)"⟩,
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "40", "(2)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "40", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"indira-gandhi-national-open-university-act-1985", "40", "(4)"⟩, ⟨"indira-gandhi-national-open-university-act-1985", "40", "(2)"⟩, "clause (2) or clause (3)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.IndiraGandhiNationalOpenUniversityAct1985

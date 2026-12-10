import IndiaLaw.Corpus.R.AllIndiaCouncilForTechnicalEducationAct1987

namespace IndiaLaw.Corpus.R.AllIndiaCouncilForTechnicalEducationAct1987
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"all-india-council-for-technical-education-act-1987", "2", "(a)"⟩, ⟨"university-grants-commission-act-1956", "4", ""⟩, "section 4 of the University Grants Commission Act, 1956"⟩,
  ⟨⟨"all-india-council-for-technical-education-act-1987", "2", "(b)"⟩, ⟨"all-india-council-for-technical-education-act-1987", "3", ""⟩, "section 3"⟩,
  ⟨⟨"all-india-council-for-technical-education-act-1987", "2", "(c)"⟩, ⟨"all-india-council-for-technical-education-act-1987", "16", ""⟩, "section 16"⟩,
  ⟨⟨"all-india-council-for-technical-education-act-1987", "2", "(i)"⟩, ⟨"university-grants-commission-act-1956", "2", "(f)"⟩, "clause (f) of section 2 of the University Grants Commission Act, 1956"⟩,
  ⟨⟨"all-india-council-for-technical-education-act-1987", "2", "(i)"⟩, ⟨"university-grants-commission-act-1956", "3", ""⟩, "section 3 of that Act"⟩,
  ⟨⟨"all-india-council-for-technical-education-act-1987", "3", "(4)(i)"⟩, ⟨"all-india-council-for-technical-education-act-1987", "3", "(4)(g)"⟩, "clauses (g) and (h)"⟩,
  ⟨⟨"all-india-council-for-technical-education-act-1987", "3", "(4)(i)"⟩, ⟨"all-india-council-for-technical-education-act-1987", "3", "(4)(h)"⟩, "clauses (g) and (h)"⟩,
  ⟨⟨"all-india-council-for-technical-education-act-1987", "3", "(5)"⟩, ⟨"all-india-council-for-technical-education-act-1987", "3", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"all-india-council-for-technical-education-act-1987", "7", "(2)"⟩, ⟨"all-india-council-for-technical-education-act-1987", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"all-india-council-for-technical-education-act-1987", "11", "(2)"⟩, ⟨"all-india-council-for-technical-education-act-1987", "11", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"all-india-council-for-technical-education-act-1987", "11", "(4)"⟩, ⟨"all-india-council-for-technical-education-act-1987", "11", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"all-india-council-for-technical-education-act-1987", "12", "(2)(g)"⟩, ⟨"all-india-council-for-technical-education-act-1987", "3", "(4)(k)"⟩, "clause (k) of sub-section (4) of section 3"⟩,
  ⟨⟨"all-india-council-for-technical-education-act-1987", "21", "(1)"⟩, ⟨"all-india-council-for-technical-education-act-1987", "20", ""⟩, "section 20"⟩,
  ⟨⟨"all-india-council-for-technical-education-act-1987", "21", "(2)"⟩, ⟨"all-india-council-for-technical-education-act-1987", "21", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"all-india-council-for-technical-education-act-1987", "21", "(3)"⟩, ⟨"all-india-council-for-technical-education-act-1987", "21", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"all-india-council-for-technical-education-act-1987", "21", "(3)(a)"⟩, ⟨"all-india-council-for-technical-education-act-1987", "3", ""⟩, "section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.AllIndiaCouncilForTechnicalEducationAct1987

import IndiaLaw.Corpus.R.RajivGandhiNationalAviationUniversityAct2013

namespace IndiaLaw.Corpus.R.RajivGandhiNationalAviationUniversityAct2013
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"rajiv-gandhi-national-aviation-university-act-2013", "2", "(z)"⟩, ⟨"university-grants-commission-act-1956", "4", ""⟩, "section 4 of the University Grants Commission Act, 1956"⟩,
  ⟨⟨"rajiv-gandhi-national-aviation-university-act-2013", "5", "(2)"⟩, ⟨"rajiv-gandhi-national-aviation-university-act-2013", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"rajiv-gandhi-national-aviation-university-act-2013", "9", "(4)"⟩, ⟨"rajiv-gandhi-national-aviation-university-act-2013", "9", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"rajiv-gandhi-national-aviation-university-act-2013", "9", "(5)"⟩, ⟨"rajiv-gandhi-national-aviation-university-act-2013", "9", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"rajiv-gandhi-national-aviation-university-act-2013", "27", "(2)"⟩, ⟨"rajiv-gandhi-national-aviation-university-act-2013", "27", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"rajiv-gandhi-national-aviation-university-act-2013", "27", "(5)"⟩, ⟨"rajiv-gandhi-national-aviation-university-act-2013", "27", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"rajiv-gandhi-national-aviation-university-act-2013", "30", "(3)"⟩, ⟨"rajiv-gandhi-national-aviation-university-act-2013", "30", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"rajiv-gandhi-national-aviation-university-act-2013", "33", "(2)"⟩, ⟨"rajiv-gandhi-national-aviation-university-act-2013", "33", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"rajiv-gandhi-national-aviation-university-act-2013", "34", "(3)"⟩, ⟨"rajiv-gandhi-national-aviation-university-act-2013", "34", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"rajiv-gandhi-national-aviation-university-act-2013", "35", "(2)"⟩, ⟨"rajiv-gandhi-national-aviation-university-act-2013", "36", ""⟩, "section 36"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.RajivGandhiNationalAviationUniversityAct2013

import IndiaLaw.Corpus.R.SuppressionOfUnlawfulActsAgainstSafetyOfCivilAviationAct1982

namespace IndiaLaw.Corpus.R.SuppressionOfUnlawfulActsAgainstSafetyOfCivilAviationAct1982
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "1", "(2)"⟩, ⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "3", ""⟩, "section 3"⟩,
  ⟨⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "3", "(2)"⟩, ⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "3A", "(2)"⟩, ⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "3A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "4", "(2)"⟩, ⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "5", "(1)"⟩, ⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "5", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "5", "(1)"⟩, ⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "3", ""⟩, "section 3"⟩,
  ⟨⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "5", "(2)"⟩, ⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "3", ""⟩, "section 3"⟩,
  ⟨⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "5A", "(2)"⟩, ⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "5A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "5C", "(1)(a)"⟩, ⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "5B", "(1)"⟩, "sub-section (1) of section 5B"⟩,
  ⟨⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "5C", "(1)(c)"⟩, ⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "5C", "(1)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "6", "(1)"⟩, ⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "3", ""⟩, "section 3 and section 4"⟩,
  ⟨⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "6", "(1)"⟩, ⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "4", ""⟩, "section 3 and section 4"⟩,
  ⟨⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "6A", "(2)"⟩, ⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "6A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "9A", ""⟩, ⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "3", ""⟩, "sections 3, 3A and 4"⟩,
  ⟨⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "9A", ""⟩, ⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "3A", ""⟩, "sections 3, 3A and 4"⟩,
  ⟨⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "9A", ""⟩, ⟨"suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", "4", ""⟩, "sections 3, 3A and 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SuppressionOfUnlawfulActsAgainstSafetyOfCivilAviationAct1982

import IndiaLaw.Corpus.R.PondicherryExtensionOfLawsAct1968

namespace IndiaLaw.Corpus.R.PondicherryExtensionOfLawsAct1968
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "3", "(2)"⟩, ⟨"pondicherry-extension-of-laws-act-1968", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "4", "(1)"⟩, ⟨"pondicherry-extension-of-laws-act-1968", "3", "(1)"⟩, "sub-section (1) of section 3"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "4", "(2)"⟩, ⟨"pondicherry-extension-of-laws-act-1968", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", ""⟩, ⟨"pondicherry-extension-of-laws-act-1968", "3", "(2)"⟩, "sub-section (2) of section 3"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", ""⟩, ⟨"pondicherry-extension-of-laws-act-1968", "3", ""⟩, "section 3"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", ""⟩, ⟨"pondicherry-extension-of-laws-act-1968", "1", ""⟩, "section 1"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", ""⟩, ⟨"pondicherry-extension-of-laws-act-1968", "7", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", ""⟩, ⟨"pondicherry-extension-of-laws-act-1968", "2", ""⟩, "section 2"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", ""⟩, ⟨"pondicherry-extension-of-laws-act-1968", "7", ""⟩, "section 7"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", ""⟩, ⟨"pondicherry-extension-of-laws-act-1968", "4", ""⟩, "Sections 3 and 4"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", "(iii)"⟩, ⟨"pondicherry-extension-of-laws-act-1968", "5", ""⟩, "section 5"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", "(iii)"⟩, ⟨"pondicherry-extension-of-laws-act-1968", "7", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", "(iii)"⟩, ⟨"pondicherry-extension-of-laws-act-1968", "6", ""⟩, "Section 6"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", "(iii)"⟩, ⟨"pondicherry-extension-of-laws-act-1968", "3", ""⟩, "section 3"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", "(iii)"⟩, ⟨"pondicherry-extension-of-laws-act-1968", "1", ""⟩, "section (1) of section 17"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", "(2)"⟩, ⟨"pondicherry-extension-of-laws-act-1968", "2", ""⟩, "section 2"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", "(2)"⟩, ⟨"pondicherry-extension-of-laws-act-1968", "7", "(2)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", "(2)"⟩, ⟨"pondicherry-extension-of-laws-act-1968", "3", ""⟩, "section 3"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", "(2)(b)"⟩, ⟨"pondicherry-extension-of-laws-act-1968", "7", "(2)"⟩, "sub-section (2)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PondicherryExtensionOfLawsAct1968

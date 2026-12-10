import IndiaLaw.Corpus.R.CentralLawsExtensionToJammuAndKashmirAct1968

namespace IndiaLaw.Corpus.R.CentralLawsExtensionToJammuAndKashmirAct1968
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(a)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "4", ""⟩, "section 4, (b)"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(a)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "5", ""⟩, "section 5"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(a)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "2", ""⟩, "section 2"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(a)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "1", ""⟩, "Section 1"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(a)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(a)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(a)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(b)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(b)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "1", ""⟩, "Section 1"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(b)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(b)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "2", ""⟩, "Section 2"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(b)(iii)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(b)(iii)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "1", ""⟩, "Section 1"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(b)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "3", ""⟩, "Section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CentralLawsExtensionToJammuAndKashmirAct1968

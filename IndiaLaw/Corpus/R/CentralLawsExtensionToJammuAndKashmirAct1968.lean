import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralLawsExtensionToJammuAndKashmirAct1968

namespace IndiaLaw.Corpus.R.CentralLawsExtensionToJammuAndKashmirAct1968
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralLawsExtensionToJammuAndKashmirAct1968.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(a)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(9A)"⟩, "clause (9A)"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(a)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(4)"⟩, "sub-sections (2) and (4)"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(a)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(3)"⟩, "sub-sections (2), (3), (4) and (5)"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(a)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(5)"⟩, "sub-sections (2), (3), (4) and (5)"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(b)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(b)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(b)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(h)"⟩, "clause (h)"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(b)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(5)"⟩, "sub-section (5)"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(a)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2A)"⟩, "sub-section (2A)"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(b)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(6)"⟩, "sub-section (6)"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(b)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(b)(iii)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(2)(b)"⟩, ⟨"central-laws-extension-to-jammu-and-kashmir-act-1968", "6", "(f)"⟩, "sub-clause (f)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CentralLawsExtensionToJammuAndKashmirAct1968

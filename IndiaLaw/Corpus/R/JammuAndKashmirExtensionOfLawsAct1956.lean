import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.JammuAndKashmirExtensionOfLawsAct1956

namespace IndiaLaw.Corpus.R.JammuAndKashmirExtensionOfLawsAct1956
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.JammuAndKashmirExtensionOfLawsAct1956.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(2)(a)"⟩, ⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(6)"⟩, "clause (6)"⟩,
  ⟨⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(2)(a)"⟩, ⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(2)(a)"⟩, ⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(7A)"⟩, "clause (7A)"⟩,
  ⟨⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(2)(a)(i)"⟩, ⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(2)(a)(i)"⟩, ⟨"jammu-and-kashmir-extension-of-laws-act-1956", "4C", ""⟩, "section 4C"⟩,
  ⟨⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(2)(a)(i)"⟩, ⟨"jammu-and-kashmir-extension-of-laws-act-1956", "5A", ""⟩, "Section 5A"⟩,
  ⟨⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(2)(a)(i)"⟩, ⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(1A)"⟩, "clause (1A)"⟩,
  ⟨⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(2)(a)"⟩, ⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(II)"⟩, "clause (II)"⟩,
  ⟨⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(2)(a)"⟩, ⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(g)"⟩, "clause (g)"⟩,
  ⟨⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(2)(a)"⟩, ⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(2)(a)"⟩, ⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(e)"⟩, "clause (e)"⟩,
  ⟨⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(2)(a)"⟩, ⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(14A)"⟩, "clause (14A)"⟩,
  ⟨⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(2)(a)"⟩, ⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(dd)"⟩, "clause (dd)"⟩,
  ⟨⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(2)(b)"⟩, ⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(m)"⟩, "clause (m)"⟩,
  ⟨⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(2)(b)"⟩, ⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(n)"⟩, "clause (n)"⟩,
  ⟨⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(2)(b)"⟩, ⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(2)(b)"⟩, ⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(gg)"⟩, "clause (gg)"⟩,
  ⟨⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(2)(b)(i)"⟩, ⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(2)(b)(i)"⟩, ⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(20)"⟩, "clause (20)"⟩,
  ⟨⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(2)(b)(i)"⟩, ⟨"jammu-and-kashmir-extension-of-laws-act-1956", "6", "(a)(iii)"⟩, "sub-clause (iii) of clause (a)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.JammuAndKashmirExtensionOfLawsAct1956

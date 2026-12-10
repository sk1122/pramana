import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AssistedReproductiveTechnologyRegulationAct2021

namespace IndiaLaw.Corpus.R.AssistedReproductiveTechnologyRegulationAct2021
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AssistedReproductiveTechnologyRegulationAct2021.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"assisted-reproductive-technology-regulation-act-2021", "33", "(2)"⟩, ⟨"assisted-reproductive-technology-regulation-act-2021", "33", "(1)(g)"⟩, "clauses (a) to (g) of sub-section (1)"⟩,
  ⟨⟨"assisted-reproductive-technology-regulation-act-2021", "42", "(1)(a)"⟩, ⟨"assisted-reproductive-technology-regulation-act-2021", "5", "(g)"⟩, "clause (g) of section 5"⟩,
  ⟨⟨"assisted-reproductive-technology-regulation-act-2021", "42", "(1)(b)"⟩, ⟨"assisted-reproductive-technology-regulation-act-2021", "8", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 8"⟩,
  ⟨⟨"assisted-reproductive-technology-regulation-act-2021", "42", "(1)(d)"⟩, ⟨"assisted-reproductive-technology-regulation-act-2021", "11", "(d)"⟩, "clause (d) of section 11"⟩,
  ⟨⟨"assisted-reproductive-technology-regulation-act-2021", "42", "(1)(e)"⟩, ⟨"assisted-reproductive-technology-regulation-act-2021", "13", "(h)"⟩, "clause (h) of section 13"⟩,
  ⟨⟨"assisted-reproductive-technology-regulation-act-2021", "42", "(1)(f)"⟩, ⟨"assisted-reproductive-technology-regulation-act-2021", "14", "(1)(d)"⟩, "clause (d) of sub-section (1) of section 14"⟩,
  ⟨⟨"assisted-reproductive-technology-regulation-act-2021", "42", "(1)(s)"⟩, ⟨"assisted-reproductive-technology-regulation-act-2021", "24", "(h)"⟩, "clause (h) of section 24"⟩,
  ⟨⟨"assisted-reproductive-technology-regulation-act-2021", "42", "(1)(t)"⟩, ⟨"assisted-reproductive-technology-regulation-act-2021", "27", "(2)(c)"⟩, "clause (c) of sub-section (2) of section 27"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.AssistedReproductiveTechnologyRegulationAct2021

import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CoffeeAct1942
import IndiaLaw.Corpus.A.CustomsAct1962

namespace IndiaLaw.Corpus.R.CoffeeAct1942
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CoffeeAct1942.index, IndiaLaw.Corpus.A.CustomsAct1962.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"coffee-act-1942", "3", "(c)"⟩, ⟨"customs-act-1962", "3", ""⟩, "clause (b) of section 3 of the Customs Act, 1962"⟩,
  ⟨⟨"coffee-act-1942", "4", "(2A)"⟩, ⟨"coffee-act-1942", "4", "(2)(c)"⟩, "clause (c) of sub-section (2)"⟩,
  ⟨⟨"coffee-act-1942", "7", ""⟩, ⟨"coffee-act-1942", "7", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"coffee-act-1942", "31", "(1)(a)"⟩, ⟨"coffee-act-1942", "13", "(1)"⟩, "sub-section (1) of section 13"⟩,
  ⟨⟨"coffee-act-1942", "48", "(2)(i)"⟩, ⟨"coffee-act-1942", "4", "(2)(c)"⟩, "clause (c) of sub-section (2) of section 4"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.CoffeeAct1942

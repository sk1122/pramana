import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralUniversitiesAct2009
import IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956

namespace IndiaLaw.Corpus.R.CentralUniversitiesAct2009
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralUniversitiesAct2009.index, IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"central-universities-act-2009", "6", "(xix)(xxv)"⟩, ⟨"central-universities-act-2009", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"central-universities-act-2009", "47", "(6)(i)"⟩, ⟨"central-universities-act-2009", "47", "(iv)"⟩, "sub-clause (iv)"⟩,
  ⟨⟨"central-universities-act-2009", "47", "(4)"⟩, ⟨"central-universities-act-2009", "47", "(a)"⟩, "sub-clause (a)"⟩,
  ⟨⟨"central-universities-act-2009", "48", "(6)(i)"⟩, ⟨"central-universities-act-2009", "48", "(ii)"⟩, "sub-clause (ii)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CentralUniversitiesAct2009

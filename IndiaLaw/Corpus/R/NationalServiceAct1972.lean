import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NationalServiceAct1972

namespace IndiaLaw.Corpus.R.NationalServiceAct1972
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NationalServiceAct1972.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-service-act-1972", "19", "(6)(i)"⟩, ⟨"national-service-act-1972", "14", "(4)(b)"⟩, "clause (b) of sub-section (4) of section 14"⟩,
  ⟨⟨"national-service-act-1972", "23", "(1)(c)"⟩, ⟨"national-service-act-1972", "23", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"national-service-act-1972", "23", "(1)(c)(i)"⟩, ⟨"national-service-act-1972", "23", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"national-service-act-1972", "23", "(1)(c)(i)"⟩, ⟨"national-service-act-1972", "23", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"national-service-act-1972", "23", "(5)"⟩, ⟨"national-service-act-1972", "23", "(2)"⟩, "sub-section (2)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.NationalServiceAct1972

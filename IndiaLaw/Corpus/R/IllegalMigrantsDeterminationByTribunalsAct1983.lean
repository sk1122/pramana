import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.IllegalMigrantsDeterminationByTribunalsAct1983

namespace IndiaLaw.Corpus.R.IllegalMigrantsDeterminationByTribunalsAct1983
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.IllegalMigrantsDeterminationByTribunalsAct1983.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"illegal-migrants-determination-by-tribunals-act-1983", "8", "(3)"⟩, ⟨"illegal-migrants-determination-by-tribunals-act-1983", "8", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"illegal-migrants-determination-by-tribunals-act-1983", "8", "(5)"⟩, ⟨"illegal-migrants-determination-by-tribunals-act-1983", "8", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"illegal-migrants-determination-by-tribunals-act-1983", "11", "(1)"⟩, ⟨"illegal-migrants-determination-by-tribunals-act-1983", "8", "(2)"⟩, "sub-section (2) of section 8"⟩,
  ⟨⟨"illegal-migrants-determination-by-tribunals-act-1983", "14", ""⟩, ⟨"illegal-migrants-determination-by-tribunals-act-1983", "8", "(2)"⟩, "sub-section (2) of that section"⟩,
  ⟨⟨"illegal-migrants-determination-by-tribunals-act-1983", "15", "(8)"⟩, ⟨"illegal-migrants-determination-by-tribunals-act-1983", "8", "(2)"⟩, "sub-section (2) of section 8"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.IllegalMigrantsDeterminationByTribunalsAct1983

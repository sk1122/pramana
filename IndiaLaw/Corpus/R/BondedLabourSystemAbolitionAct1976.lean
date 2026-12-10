import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BondedLabourSystemAbolitionAct1976

namespace IndiaLaw.Corpus.R.BondedLabourSystemAbolitionAct1976
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BondedLabourSystemAbolitionAct1976.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"bonded-labour-system-abolition-act-1976", "2", "(g)(i)"⟩, ⟨"bonded-labour-system-abolition-act-1976", "2", "(1)"⟩, "sub-clause (1)"⟩,
  ⟨⟨"bonded-labour-system-abolition-act-1976", "2", "(g)(i)"⟩, ⟨"bonded-labour-system-abolition-act-1976", "2", "(2)"⟩, "sub-clauses (2) to (4)"⟩,
  ⟨⟨"bonded-labour-system-abolition-act-1976", "2", "(g)(i)"⟩, ⟨"bonded-labour-system-abolition-act-1976", "2", "(3)"⟩, "sub-clauses (2) to (4)"⟩,
  ⟨⟨"bonded-labour-system-abolition-act-1976", "2", "(g)(i)"⟩, ⟨"bonded-labour-system-abolition-act-1976", "2", "(4)"⟩, "sub-clauses (2) to (4)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.BondedLabourSystemAbolitionAct1976

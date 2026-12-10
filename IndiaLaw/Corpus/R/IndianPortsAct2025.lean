import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.IndianPortsAct2025
import IndiaLaw.Corpus.A.MajorPortAuthoritiesAct2021

namespace IndiaLaw.Corpus.R.IndianPortsAct2025
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.IndianPortsAct2025.index, IndiaLaw.Corpus.A.MajorPortAuthoritiesAct2021.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"indian-ports-act-2025", "76", "(2)(g)"⟩, ⟨"indian-ports-act-2025", "24", "(4)(b)"⟩, "clause (b) of sub-section (4) of section 24"⟩,
  ⟨⟨"indian-ports-act-2025", "77", "(2)(b)"⟩, ⟨"indian-ports-act-2025", "16", "(4)(d)"⟩, "clause (d) of sub-section (4) of section 16"⟩,
  ⟨⟨"indian-ports-act-2025", "77", "(2)(h)"⟩, ⟨"indian-ports-act-2025", "24", "(4)(b)"⟩, "clause (b) of sub-section (4) of section 24"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.IndianPortsAct2025

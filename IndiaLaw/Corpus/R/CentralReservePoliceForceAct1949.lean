import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralReservePoliceForceAct1949

namespace IndiaLaw.Corpus.R.CentralReservePoliceForceAct1949
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralReservePoliceForceAct1949.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"central-reserve-police-force-act-1949", "10", "(p)"⟩, ⟨"central-reserve-police-force-act-1949", "10", "(e)"⟩, "clauses (e) to (l)"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "10", "(p)"⟩, ⟨"central-reserve-police-force-act-1949", "10", "(f)"⟩, "clauses (e) to (l)"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "10", "(p)"⟩, ⟨"central-reserve-police-force-act-1949", "10", "(g)"⟩, "clauses (e) to (l)"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "10", "(p)"⟩, ⟨"central-reserve-police-force-act-1949", "10", "(h)"⟩, "clauses (e) to (l)"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "10", "(p)"⟩, ⟨"central-reserve-police-force-act-1949", "10", "(i)"⟩, "clauses (e) to (l)"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "10", "(p)"⟩, ⟨"central-reserve-police-force-act-1949", "10", "(j)"⟩, "clauses (e) to (l)"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "10", "(p)"⟩, ⟨"central-reserve-police-force-act-1949", "10", "(k)"⟩, "clauses (e) to (l)"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "10", "(p)"⟩, ⟨"central-reserve-police-force-act-1949", "10", "(l)"⟩, "clauses (e) to (l)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CentralReservePoliceForceAct1949

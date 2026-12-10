import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ForwardContractsRegulationAct1952
import IndiaLaw.Corpus.A.GeneralClausesAct1897

namespace IndiaLaw.Corpus.R.ForwardContractsRegulationAct1952
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ForwardContractsRegulationAct1952.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"forward-contracts-regulation-act-1952", "8", "(3)(a)"⟩, ⟨"forward-contracts-regulation-act-1952", "8", "(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"forward-contracts-regulation-act-1952", "8", "(3)(a)"⟩, ⟨"forward-contracts-regulation-act-1952", "8", "(c)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"forward-contracts-regulation-act-1952", "20", "(a)(ii)"⟩, ⟨"forward-contracts-regulation-act-1952", "20", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"forward-contracts-regulation-act-1952", "20", "(a)(ii)"⟩, ⟨"forward-contracts-regulation-act-1952", "20", "(e)"⟩, "clause (e)"⟩,
  ⟨⟨"forward-contracts-regulation-act-1952", "23", "(b)"⟩, ⟨"forward-contracts-regulation-act-1952", "20", "(d)"⟩, "clause (d) of section 20"⟩,
  ⟨⟨"forward-contracts-regulation-act-1952", "23", "(c)"⟩, ⟨"forward-contracts-regulation-act-1952", "20", "(e)"⟩, "clause (e) of section 20"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ForwardContractsRegulationAct1952

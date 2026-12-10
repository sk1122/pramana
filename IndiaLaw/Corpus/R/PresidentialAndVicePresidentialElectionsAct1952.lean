import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NegotiableInstrumentsAct1881
import IndiaLaw.Corpus.A.PresidentialAndVicePresidentialElectionsAct1952
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950

namespace IndiaLaw.Corpus.R.PresidentialAndVicePresidentialElectionsAct1952
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NegotiableInstrumentsAct1881.index, IndiaLaw.Corpus.A.PresidentialAndVicePresidentialElectionsAct1952.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"presidential-and-vice-presidential-elections-act-1952", "5E", "(4)"⟩, ⟨"presidential-and-vice-presidential-elections-act-1952", "5E", "(3)(b)"⟩, "clauses (b) to (e) of sub-section (3)"⟩,
  ⟨⟨"presidential-and-vice-presidential-elections-act-1952", "5E", "(4)"⟩, ⟨"presidential-and-vice-presidential-elections-act-1952", "5E", "(3)(c)"⟩, "clauses (b) to (e) of sub-section (3)"⟩,
  ⟨⟨"presidential-and-vice-presidential-elections-act-1952", "5E", "(4)"⟩, ⟨"presidential-and-vice-presidential-elections-act-1952", "5E", "(3)(d)"⟩, "clauses (b) to (e) of sub-section (3)"⟩,
  ⟨⟨"presidential-and-vice-presidential-elections-act-1952", "5E", "(4)"⟩, ⟨"presidential-and-vice-presidential-elections-act-1952", "5E", "(3)(e)"⟩, "clauses (b) to (e) of sub-section (3)"⟩,
  ⟨⟨"presidential-and-vice-presidential-elections-act-1952", "27", "(2)(a)"⟩, ⟨"presidential-and-vice-presidential-elections-act-1952", "27", "(b)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"presidential-and-vice-presidential-elections-act-1952", "41", "(1)(a)"⟩, ⟨"presidential-and-vice-presidential-elections-act-1952", "41", "(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"presidential-and-vice-presidential-elections-act-1952", "41", "(1)(a)"⟩, ⟨"presidential-and-vice-presidential-elections-act-1952", "41", "(c)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"presidential-and-vice-presidential-elections-act-1952", "51", "(2)(a)"⟩, ⟨"presidential-and-vice-presidential-elections-act-1952", "51", "(b)"⟩, "clause (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.PresidentialAndVicePresidentialElectionsAct1952
